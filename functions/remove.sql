-- Drop all tables in correct order (child tables first, parent tables last)
begin;

-- Drop all tables with CASCADE to handle foreign key constraints
drop table if exists public."_FamilyUser" CASCADE;

drop table if exists public.ambulance_appointments CASCADE;

drop table if exists public.appointment_details CASCADE;

drop table if exists public.appointments CASCADE;

drop table if exists public.bookings CASCADE;

drop table if exists public.commission_pools CASCADE;

drop table if exists public.commission_structures CASCADE;

drop table if exists public."CommissionConfiguration" CASCADE;

drop table if exists public.configurations CASCADE;

drop table if exists public.dental_appointments CASCADE;

drop table if exists public.diagnostic_appointments CASCADE;

drop table if exists public.doctors CASCADE;

drop table if exists public.documents CASCADE;

drop table if exists public.eye_care_appointments CASCADE;

drop table if exists public.families CASCADE;

drop table if exists public.family_members CASCADE;

drop table if exists public.health_card_prices CASCADE;

drop table if exists public.health_card_sales CASCADE;

drop table if exists public.health_cards CASCADE;

drop table if exists public.home_care_appointments CASCADE;

drop table if exists public.investment_pools CASCADE;

drop table if exists public.investments CASCADE;

drop table if exists public.investor_distributions CASCADE;

drop table if exists public.investor_earnings CASCADE;

drop table if exists public.invoices CASCADE;

drop table if exists public.medical_appointments CASCADE;

drop table if exists public.medical_records CASCADE;

drop table if exists public.notifications CASCADE;

drop table if exists public.owners CASCADE;

drop table if exists public.partner_commissions CASCADE;

drop table if exists public.partner_earnings CASCADE;

drop table if exists public.partner_investments CASCADE;

drop table if exists public.partner_referrals CASCADE;

drop table if exists public.partner_shares CASCADE;

drop table if exists public.pharmacy_appointments CASCADE;

drop table if exists public.physio_appointments CASCADE;

drop table if exists public.referral_commission_rules CASCADE;

drop table if exists public.refresh_tokens CASCADE;

drop table if exists public.revenue_distributions CASCADE;

drop table if exists public.reviews CASCADE;

drop table if exists public.service_categories CASCADE;

drop table if exists public.service_providers CASCADE;

drop table if exists public.services CASCADE;

drop table if exists public.subscription_revenues CASCADE;

drop table if exists public.symptoms CASCADE;

drop table if exists public.transactions CASCADE;

drop table if exists public.user_health_profiles CASCADE;

drop table if exists public.user_investor_profiles CASCADE;

drop table if exists public.user_partner_profiles CASCADE;

drop table if exists public.user_profiles CASCADE;

drop table if exists public.user_symptoms CASCADE;

drop table if exists public.user_wallet_profiles CASCADE;

drop table if exists public.users CASCADE;

drop table if exists public.vendor_commission_rules CASCADE;

drop table if exists public.vendor_subscription_plans CASCADE;

drop table if exists public.vendor_subscriptions CASCADE;

drop table if exists public.vendors CASCADE;

drop table if exists public.wallets CASCADE;

drop table if exists public.withdrawal_charges CASCADE;

drop table if exists public.withdrawals CASCADE;

-- Drop the new tables that were added to your schema
drop table if exists public.drivers CASCADE;

drop table if exists public.vehicles CASCADE;

drop table if exists public.equipment CASCADE;

drop table if exists public.service_bookings CASCADE;

drop table if exists public.lab_test_categories CASCADE;

drop table if exists public.lab_test_package_items CASCADE;

drop table if exists public.lab_test_price_history CASCADE;

drop table if exists public.lab_test_recommendations CASCADE;

drop table if exists public.lab_tests CASCADE;

drop table if exists public.service_provider_lab_tests CASCADE;

drop table if exists public.business_profiles CASCADE;
drop table if exists public.business_service_types CASCADE;
drop table if exists public.service_custom_fields CASCADE;
drop table if exists public.service_field_templates CASCADE;

commit;