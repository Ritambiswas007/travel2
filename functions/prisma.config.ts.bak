import 'dotenv/config'
import { defineConfig, env } from 'prisma/config'

export default defineConfig({
  // Point to the schemas folder
  schema: './prisma/schemas',
  
  datasource: {
    url: env('DATABASE_URL'),
    shadowDatabaseUrl: env('DIRECT_URL')
  },
})