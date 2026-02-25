-- ================================================
-- AUTO-GENERATED ROW LEVEL SECURITY (RLS) POLICIES
-- Generated from: D:/TimeDigitalsPVTLTD/Node/my-doctor/functions/prisma/schema.prisma
-- Generated on: 2025-12-17T13:49:49.105Z
-- Total tables: 62
-- ================================================

-- NOTE: These policies grant FULL access to ALL authenticated users.
-- You should customize them for production security needs.

-- 1. RefreshToken (mapped via @@map)
ALTER TABLE public.refresh_tokens ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.refresh_tokens
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 2. User (mapped via @@map)
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.users
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 3. UserProfile (mapped via @@map)
ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.user_profiles
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 4. UserHealthProfile (mapped via @@map)
ALTER TABLE public.user_health_profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.user_health_profiles
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 5. UserWalletProfile (mapped via @@map)
ALTER TABLE public.user_wallet_profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.user_wallet_profiles
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 6. UserPartnerProfile (mapped via @@map)
ALTER TABLE public.user_partner_profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.user_partner_profiles
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 7. UserInvestorProfile (mapped via @@map)
ALTER TABLE public.user_investor_profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.user_investor_profiles
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 8. Wallet (mapped via @@map)
ALTER TABLE public.wallets ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.wallets
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 9. Owner (mapped via @@map)
ALTER TABLE public.owners ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.owners
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 10. Family (mapped via @@map)
ALTER TABLE public.families ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.families
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 11. FamilyMember (mapped via @@map)
ALTER TABLE public.family_members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.family_members
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 12. Configuration (mapped via @@map)
ALTER TABLE public.configurations ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.configurations
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 13. HealthCardPrice (mapped via @@map)
ALTER TABLE public.health_card_prices ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.health_card_prices
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 14. RevenueDistribution (mapped via @@map)
ALTER TABLE public.revenue_distributions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.revenue_distributions
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 15. InvestorDistribution (mapped via @@map)
ALTER TABLE public.investor_distributions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.investor_distributions
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 16. InvestorEarning (mapped via @@map)
ALTER TABLE public.investor_earnings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.investor_earnings
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 17. Investment (mapped via @@map)
ALTER TABLE public.investments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.investments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 18. CommissionPool (mapped via @@map)
ALTER TABLE public.commission_pools ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.commission_pools
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 19. CommissionConfiguration (auto-converted)
ALTER TABLE public.commission_configuration ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.commission_configuration
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 20. CommissionStructure (mapped via @@map)
ALTER TABLE public.commission_structures ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.commission_structures
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 21. ReferralCommissionRule (mapped via @@map)
ALTER TABLE public.referral_commission_rules ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.referral_commission_rules
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 22. VendorCommissionRule (mapped via @@map)
ALTER TABLE public.vendor_commission_rules ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.vendor_commission_rules
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 23. HealthCard (mapped via @@map)
ALTER TABLE public.health_cards ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.health_cards
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 24. HealthCardSale (mapped via @@map)
ALTER TABLE public.health_card_sales ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.health_card_sales
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 25. ServiceCategory (mapped via @@map)
ALTER TABLE public.service_categories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.service_categories
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 26. Service (mapped via @@map)
ALTER TABLE public.services ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.services
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 27. Vendor (mapped via @@map)
ALTER TABLE public.vendors ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.vendors
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 28. VendorSubscription (mapped via @@map)
ALTER TABLE public.vendor_subscriptions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.vendor_subscriptions
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 29. ServiceProvider (mapped via @@map)
ALTER TABLE public.service_providers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.service_providers
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 30. Doctor (mapped via @@map)
ALTER TABLE public.doctors ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.doctors
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 31. VendorSubscriptionPlan (mapped via @@map)
ALTER TABLE public.vendor_subscription_plans ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.vendor_subscription_plans
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 32. SubscriptionRevenue (mapped via @@map)
ALTER TABLE public.subscription_revenues ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.subscription_revenues
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 33. PartnerShare (mapped via @@map)
ALTER TABLE public.partner_shares ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.partner_shares
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 34. PartnerCommission (mapped via @@map)
ALTER TABLE public.partner_commissions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.partner_commissions
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 35. InvestmentPool (mapped via @@map)
ALTER TABLE public.investment_pools ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.investment_pools
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 36. PartnerInvestment (mapped via @@map)
ALTER TABLE public.partner_investments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.partner_investments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 37. Withdrawal (mapped via @@map)
ALTER TABLE public.withdrawals ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.withdrawals
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 38. WithdrawalCharge (mapped via @@map)
ALTER TABLE public.withdrawal_charges ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.withdrawal_charges
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 39. PartnerEarning (mapped via @@map)
ALTER TABLE public.partner_earnings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.partner_earnings
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 40. PartnerReferral (mapped via @@map)
ALTER TABLE public.partner_referrals ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.partner_referrals
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 41. Appointment (mapped via @@map)
ALTER TABLE public.appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 42. MedicalAppointment (mapped via @@map)
ALTER TABLE public.medical_appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.medical_appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 43. DiagnosticAppointment (mapped via @@map)
ALTER TABLE public.diagnostic_appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.diagnostic_appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 44. PharmacyAppointment (mapped via @@map)
ALTER TABLE public.pharmacy_appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.pharmacy_appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 45. AmbulanceAppointment (mapped via @@map)
ALTER TABLE public.ambulance_appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.ambulance_appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 46. DentalAppointment (mapped via @@map)
ALTER TABLE public.dental_appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.dental_appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 47. AppointmentDetail (mapped via @@map)
ALTER TABLE public.appointment_details ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.appointment_details
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 48. EyeCareAppointment (mapped via @@map)
ALTER TABLE public.eye_care_appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.eye_care_appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 49. PhysioAppointment (mapped via @@map)
ALTER TABLE public.physio_appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.physio_appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 50. HomeCareAppointment (mapped via @@map)
ALTER TABLE public.home_care_appointments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.home_care_appointments
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 51. Invoice (mapped via @@map)
ALTER TABLE public.invoices ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.invoices
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 52. Equipment (mapped via @@map)
ALTER TABLE public.equipment ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.equipment
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 53. Driver (mapped via @@map)
ALTER TABLE public.drivers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.drivers
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 54. Vehicle (mapped via @@map)
ALTER TABLE public.vehicles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.vehicles
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 55. ServiceBooking (mapped via @@map)
ALTER TABLE public.service_bookings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.service_bookings
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 56. Transaction (mapped via @@map)
ALTER TABLE public.transactions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.transactions
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 57. Review (mapped via @@map)
ALTER TABLE public.reviews ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.reviews
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 58. Symptom (mapped via @@map)
ALTER TABLE public.symptoms ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.symptoms
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 59. UserSymptom (mapped via @@map)
ALTER TABLE public.user_symptoms ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.user_symptoms
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 60. MedicalRecord (mapped via @@map)
ALTER TABLE public.medical_records ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.medical_records
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 61. Notification (mapped via @@map)
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.notifications
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

-- 62. Document (mapped via @@map)
ALTER TABLE public.documents ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_full_access"
ON public.documents
FOR ALL
USING (auth.uid() IS NOT NULL)
WITH CHECK (auth.uid() IS NOT NULL);

