


===============================================================================
APPOINTMENT
===============================================================================

1. booking lab test 
2. doctor appointment
3. should appointment have token & number of serial 
4. user can cancle appointment 
5. 5 free appointment if user not have health card 
6. if have health card appointment request send unlimited 


===============================================================================
DOCTOR
===============================================================================





===============================================================================
SERVICE PROVIDER 
===============================================================================





===============================================================================
📘 COMMISSION & INVESTMENT SYSTEM — MASTER STRUCTURE
===============================================================================

SYSTEM OVERVIEW
│
├── Commission Types
│   ├── Health Card Commission
│   │   ├── Goes to → Referrer + Investors
│   │   └── Renewal → Same as Health Card
│   │
│   ├── Subscription Commission
│   │   └── Goes to → Investors ONLY
│   │
│   └── Investment-Based Distribution
│       └── All investor earnings depend on current investment %
│
===============================================================================

COMMISSION SYSTEM
│
├── 1️⃣ Health Card Sale (₹X)
│   │
│   ├── Referrer Commission
│   │   └── Fixed Bonus → ₹Y
│   │
│   └── Remaining Amount → (X − Y)
│       │
│       ├── Investors Pool → Z%
│       │   └── (Z / 100) × (X − Y)
│       │       └── Split by Investment %
│       │           └── Investor Share =
│       │               (Investor Investment / Total Fund) × Investor Pool
│       │
│       └── Owner Share → (100 − Z)%
│           └── ((100 − Z) / 100) × (X − Y)
│
├── 2️⃣ Subscription Sale (₹X)
│   │
│   ├── Referrer Commission
│   │   └── ❌ ₹0
│   │
│   └── Entire Amount (₹X)
│       │
│       ├── Investors Pool → 25%
│       │   └── 0.25 × ₹X
│       │       └── Split by Investment %
│       │
│       └── Owner Share → 75%
│           └── 0.75 × ₹X
│
├── 3️⃣ Renewal Sale
│   │
│   └── Same as Health Card Sale
│       ├── Referrer Bonus → ₹Y
│       └── Remaining → Investor % + Owner %
│
└── 4️⃣ Investment-Based Distribution Rules
    │
    ├── Investment Percentage
    │   └── (Investor Investment / Total Fund) × 100
    │
    ├── Commission Calculation
    │   └── Investor Commission =
    │       Investment % × Investor Pool
    │
    ├── Lock Rules
    │   ├── Min 30 Days Old Investment
    │   └── Mandatory Hold → 30 Days
    │
    └── Withdrawal Impact
        └── Lower Investment % → Lower Future Commissions

===============================================================================

📊 EXAMPLE CALCULATION
│
├── Total Fund → ₹3000
├── Your Investment → ₹2000
└── Your Investment % → 66.67%
│
├── Health Card Sale
│   │
│   ├── Investor Pool → ₹37.50
│   │   └── Your Share → 66.67% × 37.50 = ₹25
│   │
│   └── Referrer Bonus (if applicable) → ₹50
│
└── Total Earnings → ₹75

===============================================================================

🔁 Subscription Sale (Example)
│
├── Referrer Commission → ₹0
│
├── Investor Pool → 25% of Subscription Amount
│   └── Your Share → 66.67% × Investor Pool
│
└── Total Earnings → Investor Share Only

===============================================================================

💰 TOTAL EARNINGS BREAKDOWN
│
├── Health Card Earnings
│   ├── Referrer Amount (if referred)
│   └── Investor Amount (based on investment %)
│
├── Subscription Earnings
│   └── Investor Amount Only
│
└── Renewal Earnings
    └── Same as Health Card Logic

===============================================================================

👛 WALLET & ACCOUNT FORMULAS
│
├── Current Investment
│   └── Total Invested − Withdrawn Principal
│
├── Total Earnings
│   └── Health Card + Subscription + Renewal
│
├── Wallet Balance
│   └── Total Earnings − Withdrawn Earnings
│
└── Total Withdrawn
    └── Principal Withdrawals + Earnings Withdrawals

===============================================================================

📊 INVESTOR DASHBOARD STRUCTURE
│
├── 💰 Investment Status
│   ├── Total Invested Amount
│   ├── Active (Locked) Investment
│   ├── Withdrawable Investment (After 30 Days)
│   └── Current Investment %
│
├── 📈 Earnings Summary
│   ├── Health Card Earnings
│   ├── Subscription Earnings
│   ├── Renewal Earnings
│   └── Total Earnings (Lifetime)
│
├── 👛 Wallet Overview
│   ├── Wallet Balance (Available)
│   ├── Pending Earnings
│   └── Wallet Total
│
├── 🏧 Withdrawal Summary
│   ├── Total Withdrawn
│   ├── Last Withdrawal Date
│   └── Next Eligible Withdrawal Date
│
└── 📉 Impact Metrics
    ├── Investment % Before Withdrawal
    ├── Investment % After Withdrawal
    └── Future Commission Impact

===============================================================================
COMPLETE FLOW EXAMPLE
===============================================================================

1. Health Card Sale (₹1000)
   ↓
2. RevenueEvent created
   ↓
3. Calculate: ₹50 referrer bonus (₹Y)
   ↓
4. Remaining: ₹950 (X − Y)
   ↓
5. Investor Pool: 25% of ₹950 = ₹237.50
   ↓
6. Get InvestmentSnapshot for today
   ↓
7. Total Fund: ₹3000, Investor A: ₹2000 (66.67%)
   ↓
8. Investor A gets: 66.67% of ₹237.50 = ₹158.33
   ↓
9. Create InvestorEarning record
   ↓
10. Update wallets

===============================================================================
COMPLETE FLOW EXAMPLE
===============================================================================


1. SUBSCRIPTION SALE (₹1000)
   ↓
   Event: Vendor purchases subscription for ₹1000
   ↓
   Database: Create VendorSubscription record
   ↓

2. REVENUE EVENT CREATED
   ↓
   Event: RevenueEvent record created
   ↓
   Database: RevenueEvent {
     eventType: "SUBSCRIPTION",
     sourceId: "vendor-subscription-uuid",
     amount: 1000,
     referrerBonus: 0,  // No referrer bonus for subscriptions
     status: "PENDING"
   }
   ↓

3. CALCULATE DISTRIBUTION
   ↓
   Logic: Entire amount (₹1000) goes to distribution
   ↓
   Configuration: 
     - Investor Pool: 25% (from CommissionConfiguration)
     - Owner Share: 75%
   ↓
   Calculations:
     • Investor Pool Amount: 25% × ₹1000 = ₹250
     • Owner Share Amount: 75% × ₹1000 = ₹750
   ↓

4. GET INVESTMENT SNAPSHOT
   ↓
   Query: Get latest InvestmentSnapshot for today
   ↓
   Database: InvestmentSnapshot {
     snapshotDate: "2024-01-15",
     totalFund: ₹5000,  // Total investment pool today
     investorCount: 3
   }
   ↓

5. GET INDIVIDUAL INVESTOR SNAPSHOTS
   ↓
   Query: Get all active investor snapshots for today
   ↓
   Database: [
     Investor A: { investment: ₹3000, percent: 60.0% },
     Investor B: { investment: ₹1500, percent: 30.0% },
     Investor C: { investment: ₹500, percent: 10.0% }
   ]
   ↓

6. CALCULATE INVESTOR SHARES
   ↓
   Investor Pool: ₹250
   ↓
   Distribution:
     • Investor A (60%): 60% × ₹250 = ₹150
     • Investor B (30%): 30% × ₹250 = ₹75
     • Investor C (10%): 10% × ₹250 = ₹25
   ↓

7. CREATE REVENUE DISTRIBUTION
   ↓
   Database: RevenueDistribution {
     sourceType: "SUBSCRIPTION",
     sourceId: "vendor-subscription-uuid",
     totalAmount: 1000,
     saleAmount: 1000,
     referrerBonus: 0,  // No referrer for subscriptions
     remainingAfterBonus: 1000,
     
     investorPoolPercent: 25,
     ownerSharePercent: 75,
     
     investorPoolAmount: 250,
     ownerShareAmount: 750,
     
     ownerId: "owner-uuid",
     poolId: "daily-pool-uuid",
     isDistributed: false
   }
   ↓

8. CREATE INVESTOR DISTRIBUTIONS
   ↓
   Database: Create InvestorDistribution records:
   ↓
   InvestorDistribution A {
     investorId: "investor-a-uuid",
     distributionId: "revenue-distribution-uuid",
     investmentAtTime: 3000,
     totalPoolAtTime: 5000,
     investmentPercent: 60.0,
     entitledAmount: 150,
     distributedAmount: 0,  // Will be updated when distributed
     status: "PENDING"
   }
   ↓
   InvestorDistribution B {
     investorId: "investor-b-uuid",
     investmentPercent: 30.0,
     entitledAmount: 75,
     status: "PENDING"
   }
   ↓
   InvestorDistribution C {
     investorId: "investor-c-uuid",
     investmentPercent: 10.0,
     entitledAmount: 25,
     status: "PENDING"
   }
   ↓

9. CREATE INVESTOR EARNINGS
   ↓
   Database: Create InvestorEarning records:
   ↓
   InvestorEarning A {
     investorId: "investor-a-uuid",
     sourceType: "SUBSCRIPTION",
     distributionId: "revenue-distribution-uuid",
     amount: 150,
     status: "PENDING",
     isWithdrawable: false,
     earnedAt: now(),
     lockedUntil: now() + 30 days  // Minimum 30-day lock
   }
   ↓
   (Repeat for Investors B and C)
   ↓

10. UPDATE INVESTOR WALLETS (Pending Earnings)
    ↓
    Database: Update User records:
    ↓
    User A: {
      pendingEarnings: +₹150,
      totalEarnings: +₹150
    }
    ↓
    User B: {
      pendingEarnings: +₹75,
      totalEarnings: +₹75
    }
    ↓
    User C: {
      pendingEarnings: +₹25,
      totalEarnings: +₹25
    }
    ↓

11. UPDATE OWNER SHARE
    ↓
    Database: Update Owner record:
    ↓
    Owner: {
      totalRevenue: +₹750,
      availableFunds: +₹750,
      subscriptionRevenue: +₹750
    }
    ↓

12. MARK AS DISTRIBUTED
    ↓
    After all records created:
    ↓
    RevenueDistribution: {
      isDistributed: true,
      distributedAt: now()
    }
    ↓

13. CREATE TRANSACTIONS
    ↓
    Database: Create Transaction records:
    ↓
    Transaction 1: {
      type: "SUBSCRIPTION_PAYMENT",
      amount: 1000,
      status: "COMPLETED",
      userId: "vendor-user-uuid",
      subscriptionId: "vendor-subscription-uuid"
    }
    ↓
    Transaction 2 (for Owner): {
      type: "OWNER_SHARE",
      amount: 750,
      status: "CREDIT",
      userId: "owner-user-uuid"
    }
    ↓
    // Investor transactions created when earnings become available

===============================================================================
30-DAY LOCK PERIOD FLOW
===============================================================================

Day 1: Earnings created (Status: PENDING, Locked)
↓
Day 2-29: Earnings remain locked
↓
Day 30: Earnings become available
↓
Database Updates:
  1. InvestorEarning: {
       status: "AVAILABLE",
       isWithdrawable: true,
       availableFrom: now()
     }
   ↓
  2. User: {
       pendingEarnings: -₹150,
       availableEarnings: +₹150
     }
   ↓
  3. Wallet: {
       balance: +₹150,
       investorEarnings: +₹150
     }

---------------------------------------------------------------------
WITHDRAWAL RULES SUMMARY
---------------------------------------------------------------------
1. EARNINGS WITHDRAWAL:
   • Min 30 days old earnings
   • Must be "AVAILABLE" status
   • No impact on investment percentage

2. INVESTMENT WITHDRAWAL:
   • Min 30 days old investment (earnings age)
   • Reduces investment amount
   • Affects future investment percentage
   • Cannot withdraw during first 30 days
---------------------------------------------------------------------
 EARNINGS WITHDRAWAL FLOW
---------------------------------------------------------------------
1. WITHDRAWAL REQUEST
   ↓
   Investor A requests ₹500 earnings withdrawal
   ↓
   Validation Checks:
     ✓ Wallet balance ≥ ₹500
     ✓ Available earnings ≥ ₹500
     ✓ No pending withdrawals
     ✓ Account verified
   ↓

2. CHECK EARNINGS AGE
   ↓
   Query: Get all InvestorEarning records
   WHERE: investorId = "investor-a-uuid"
     AND status = "AVAILABLE"
     AND isWithdrawable = true
     AND availableFrom <= now()  // Past 30-day lock
   ↓
   Database: [
     Earning 1: ₹200 (available from 15 days ago)
     Earning 2: ₹300 (available from 10 days ago)
     Earning 3: ₹400 (available from 5 days ago)
   ]
   Total available: ₹900
   ↓

3. VALIDATE AMOUNT
   ↓
   Request: ₹500 ≤ Available (₹900) ✓
   Can proceed
   ↓

4. SELECT EARNINGS TO WITHDRAW
   ↓
   Algorithm: FIFO (First In, First Out)
   Selected:
     • Earning 1: ₹200 (oldest)
     • Earning 2: ₹300
     Total: ₹500
   ↓

5. CREATE WITHDRAWAL RECORD
   ↓
   Database: InvestmentWithdrawal {
     investorId: "investor-a-uuid",
     type: "PROFIT",  // Earnings withdrawal
     amount: 500,
     principalAmount: 0,  // No principal for earnings
     profitAmount: 500,   // All from earnings
     status: "PENDING",
     requestedAt: now()
   }
   ↓

6. UPDATE EARNINGS STATUS
   ↓
   Database: Update InvestorEarning records:
   ↓
   Earning 1: {
     status: "WITHDRAWN",
     updatedAt: now()
   }
   ↓
   Earning 2: {
     status: "WITHDRAWN",
     updatedAt: now()
   }
   ↓

7. UPDATE USER STATS
   ↓
   Database: Update User record:
   ↓
   User A: {
     availableEarnings: -₹500,  // Decrease available
     withdrawnEarnings: +₹500,  // Increase withdrawn
     totalWithdrawnProfit: +₹500
   }
   ↓

8. UPDATE WALLET
   ↓
   Database: Update Wallet:
   ↓
   Wallet A: {
     balance: -₹500,
     investorEarnings: -₹500,
     totalDebited: +₹500
   }
   ↓

9. PROCESS PAYMENT
   ↓
   Payment gateway processing (2-3 days)
   ↓
   Database: Update withdrawal status:
   InvestmentWithdrawal: {
     status: "PROCESSING",
     processedAt: now()
   }
   ↓

10. COMPLETE WITHDRAWAL
    ↓
    After payment success:
    ↓
    Database: Final update:
    InvestmentWithdrawal: {
      status: "COMPLETED",
      completedAt: now()
    }
    ↓
    Create Transaction record:
    Transaction: {
      type: "DEBIT",
      amount: 500,
      description: "Earnings withdrawal",
      status: "COMPLETED"
    }
------------------------------------------------------------
 INVESTMENT WITHDRAWAL FLOW (Capital Withdrawal)
 -----------------------------------------------------------
 1. VALIDATION CHECKS
   ↓
   Query: Check investment eligibility
   ↓
   Investment A: {
     amount: ₹2000,
     ageInDays: 45,  // More than 30 days ✓
     isWithdrawable: true,
     withdrawablePrincipal: ₹1000
   }
   ↓
   Checks:
     ✓ Age ≥ 30 days
     ✓ Amount ≤ withdrawablePrincipal
     ✓ Not in lock period
   ↓

2. CALCULATE INVESTMENT IMPACT
   ↓
   Before withdrawal:
     • Total Fund: ₹5000
     • Investor A's Investment: ₹2000
     • Investment %: (2000/5000) × 100 = 40%
   ↓
   After withdrawal:
     • Total Fund: ₹4000 (5000 - 1000)
     • Investor A's Investment: ₹1000 (2000 - 1000)
     • New Investment %: (1000/4000) × 100 = 25%
   ↓
   Impact: 40% → 25% (15% decrease)
   ↓

3. CREATE WITHDRAWAL RECORD WITH IMPACT
   ↓
   Database: InvestmentWithdrawal {
     investorId: "investor-a-uuid",
     investmentId: "investment-a-uuid",
     type: "CAPITAL",
     amount: 1000,
     principalAmount: 1000,
     profitAmount: 0,
     
     // Impact tracking
     investmentPercentBefore: 40.0,
     investmentPercentAfter: 25.0,
     commissionImpact: 15.0,  // Percentage point loss
     
     status: "PENDING",
     requestedAt: now()
   }
   ↓

4. UPDATE INVESTMENT
   ↓
   Database: Update Investment record:
   ↓
   Investment A: {
     amount: 1000,  // Reduced from 2000
     currentInvestment: 1000,
     withdrawablePrincipal: 0,
     ageInDays: 0?  // Reset age? (Depends on logic)
   }
   ↓

5. UPDATE USER INVESTMENT STATS
   ↓
   Database: Update User:
   ↓
   User A: {
     currentInvestment: 1000,
     withdrawableInvestment: -1000,
     totalWithdrawnCapital: +1000,
     
     // Recalculate percentage
     currentInvestmentPercent: 25.0,
     lastInvestmentCalc: now()
   }
   ↓

6. UPDATE GLOBAL FUND
   ↓
   Database: Update InvestmentFund:
   ↓
   InvestmentFund: {
     totalActiveFund: -1000,
     totalWithdrawn: +1000
   }
   ↓
   Create new InvestmentSnapshot:
   InvestmentSnapshot: {
     snapshotDate: now(),
     totalFund: 4000,
     investorId: "investor-a-uuid",
     investmentAmount: 1000,
     investmentPercent: 25.0
   }
   ↓

7. UPDATE ALL INVESTOR PERCENTAGES
   ↓
   Since total fund changed, recalculate ALL investors:
   ↓
   Query: Get all active investors
   ↓
   Calculations:
     Investor B: Was ₹1500/₹5000 = 30%
               Now: ₹1500/₹4000 = 37.5% (+7.5%)
     
     Investor C: Was ₹500/₹5000 = 10%
               Now: ₹500/₹4000 = 12.5% (+2.5%)
     
     Investor D: Was ₹1000/₹5000 = 20%
               Now: ₹1000/₹4000 = 25% (+5%)
   ↓
   Update all User records with new percentages
   ↓

8. CREATE TRANSACTION
   ↓
   Database: Create Transaction:
   Transaction: {
     type: "DEBIT",
     amount: 1000,
     description: "Capital withdrawal - Investment reduced",
     status: "PENDING"
   }
   ↓

9. PROCESS PAYMENT
   ↓
   Same as earnings withdrawal
   ↓
   Update status to COMPLETED after payment

---------------------------------------------------------
 WITHDRAWAL CHARGE STRUCTURE
--------------------------------------------------------
1. EARNINGS WITHDRAWAL: 5%
2. INVESTMENT WITHDRAWAL (Capital): 2%
3. EMERGENCY WITHDRAWAL: 10%
4. PARTIAL WITHDRAWAL: 3%