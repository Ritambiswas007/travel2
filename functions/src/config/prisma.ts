// prisma.ts
import { PrismaClient } from '../generated/prisma/client';
import { Pool } from 'pg';
import { PrismaPg } from '@prisma/adapter-pg';

// Load environment variables early
if (process.env.NODE_ENV !== 'production') {
  // For local development, explicitly load .env.local
  const path = require('path');
  const dotenv = require('dotenv');
  
  const envFile = process.env.NODE_ENV === 'test' ? '.env.test' : '.env.local';
  dotenv.config({ path: path.resolve(process.cwd(), envFile) });
  
  console.log(`🔧 Loading environment from: ${envFile}`);
  console.log(`🔧 NODE_ENV: ${process.env.NODE_ENV}`);
  console.log(`🔧 DATABASE_URL exists: ${!!process.env.DATABASE_URL}`);
}

// Singleton pattern with PostgreSQL adapter
const globalForPrisma = globalThis as unknown as {
  prisma: PrismaClient | undefined;
};

const prisma = globalForPrisma.prisma ?? (() => {
  console.log('🔧 Initializing PrismaClient for Prisma v7 with PostgreSQL adapter...');
  console.log(`🔧 Environment: ${process.env.NODE_ENV}`);
  console.log(`🔧 DATABASE_URL length: ${process.env.DATABASE_URL?.length || 0}`);
  
  // Validate DATABASE_URL
  if (!process.env.DATABASE_URL) {
    console.error('❌ DATABASE_URL environment variable is not set!');
    console.error('Current environment variables:', Object.keys(process.env));
    
    if (process.env.NODE_ENV === 'development') {
      console.error('⚠️ In development mode. Make sure you have a .env.local file.');
    }
    
    // Return mock for development
    if (process.env.NODE_ENV !== 'production') {
      return createMockPrisma();
    } else {
      throw new Error('DATABASE_URL is required in production');
    }
  }
  
  try {
    // Parse DATABASE_URL to extract components
    const url = new URL(process.env.DATABASE_URL);
    console.log(`🔧 Connecting to: ${url.hostname}:${url.port}`);
    
    // 1. Create PostgreSQL connection pool
    const pool = new Pool({
      connectionString: process.env.DATABASE_URL,
      max: process.env.NODE_ENV === 'production' ? 10 : 5,
      idleTimeoutMillis: 30000,
      connectionTimeoutMillis: 10000, // Increased timeout for debugging
      ssl: process.env.NODE_ENV === 'production' ? {
        rejectUnauthorized: false
      } : false,
    });
    
    // Add pool event listeners for debugging
    pool.on('connect', () => {
      console.log('✅ Database pool connected');
    });
    
    pool.on('error', (err) => {
      console.error('❌ Database pool error:', err.message);
    });
    
    // Test connection
    pool.connect((err, client, release) => {
      if (err) {
        console.error('❌ Connection test failed:', err.message);
        return;
      }
      console.log('✅ Connection test successful');
      release();
    });
    
    // 2. Create Prisma PostgreSQL adapter
    const adapter = new PrismaPg(pool);
    
    // 3. Create PrismaClient WITH adapter
    const client = new PrismaClient({ 
      adapter,
      log: process.env.NODE_ENV === 'development' 
        ? ['query', 'error', 'warn', 'info'] 
        : ['error'],
    });
    
    // Test Prisma connection
    client.$connect()
      .then(() => {
        console.log('✅ PrismaClient connected successfully');
      })
      .catch((error) => {
        console.error('❌ PrismaClient connection failed:', error.message);
      });
    
    console.log('✅ PrismaClient v7 with PostgreSQL adapter initialized');
    return client;
  } catch (error: any) {
    console.error('❌ Failed to initialize PrismaClient v7:', error.message);
    console.error('Error details:', error);
    
    // Return a mock client that won't crash in development
    if (process.env.NODE_ENV !== 'production') {
      console.log('⚠️ Falling back to mock PrismaClient for development');
      return createMockPrisma();
    }
    throw error; // Re-throw in production
  }
})();

// Mock Prisma for fallback (development only)
function createMockPrisma() {
  console.log('⚠️ Using mock PrismaClient (database connection failed)');
  return {
    post: {
      create: async () => ({ 
        id: 1, 
        title: 'Mock', 
        content: '', 
        createdAt: new Date(), 
        updatedAt: new Date() 
      }),
      findUnique: async () => null,
      findMany: async () => [],
      update: async () => ({ 
        id: 1, 
        title: 'Updated', 
        createdAt: new Date(), 
        updatedAt: new Date() 
      }),
      delete: async () => ({ 
        id: 1, 
        title: 'Deleted', 
        createdAt: new Date(), 
        updatedAt: new Date() 
      }),
      count: async () => 0,
    },
    $connect: async () => {
      console.log('Mock DB connected');
      return Promise.resolve();
    },
    $disconnect: async () => {
      console.log('Mock DB disconnected');
      return Promise.resolve();
    },
    $on: () => {},
    $transaction: async (fn: any) => fn(),
  } as any;
}

if (process.env.NODE_ENV !== 'production') {
  globalForPrisma.prisma = prisma;
}

export default prisma;