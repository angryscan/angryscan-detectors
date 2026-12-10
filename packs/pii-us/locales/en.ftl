pack-name = US Personal Data (ADS PII US)
pack-description = Detectors for US personal and government identifiers: SSN, ITIN, EIN, NPI, ABA RTN, driver's licenses, Medicare MBI, passports, visas, USCIS/SEVIS/DoD identifiers, phone numbers, full names, and street addresses.

detector-us-ssn-name = US Social Security Number (SSN)
detector-us-ssn-description = Nine-digit US Social Security Number validated against SSA area, group, and serial rules.

detector-us-itin-name = US Individual Taxpayer Identification Number (ITIN)
detector-us-itin-description = Nine-digit IRS ITIN (9XX-50..99-XXXX range) detected with tax context or field metadata.

detector-us-ein-name = US Employer Identification Number (EIN)
detector-us-ein-description = Nine-digit IRS Employer Identification Number with valid campus prefix and tax context scoring.

detector-us-npi-name = US National Provider Identifier (NPI)
detector-us-npi-description = Ten-digit CMS healthcare provider identifier validated with 80840-prefixed Luhn checksum.

detector-us-rtn-name = US ABA Routing Transit Number (RTN)
detector-us-rtn-description = Nine-digit ABA bank routing number validated by Federal Reserve prefix and mod-10 weighted checksum.

detector-us-driver-license-name = US Driver's License Number
detector-us-driver-license-description = US state driver's license number across multi-state alphanumeric formats with DMV/license context scoring.

detector-us-medicare-mbi-name = US Medicare Beneficiary Identifier (MBI)
detector-us-medicare-mbi-description = 11-character CMS Medicare Beneficiary Identifier enforcing excluded character rules (S, L, O, I, B, Z).

detector-us-passport-name = US Passport Number
detector-us-passport-description = US passport number (9 digits or 1 letter + 8 digits) detected strictly with passport context or column metadata.

detector-us-visa-name = US Visa Number
detector-us-visa-description = US visa foil number detected strictly with immigration/visa context and payment card suppression.

detector-us-uscis-name = USCIS Receipt Number
detector-us-uscis-description = 13-character USCIS case receipt identifier prefixed by service center code (EAC, WAC, LIN, SRC, NBC, MSC, IOE).

detector-us-sevis-name = SEVIS ID
detector-us-sevis-description = 11-character Student and Exchange Visitor Information System identifier (N + 10 digits) with SEVIS context.

detector-us-alien-reg-name = USCIS Alien Registration Number (A-Number)
detector-us-alien-reg-description = 7- to 9-digit DHS/USCIS A-Number with A-prefix and immigration context scoring.

detector-us-dod-id-name = US DoD ID / EDIPI
detector-us-dod-id-description = 10-digit Department of Defense Electronic Data Interchange Personal Identifier requiring DoD/EDIPI context.

detector-us-nsn-name = National / NATO Stock Number (NSN)
detector-us-nsn-description = 13-digit formatted NATO/National Stock Number (XXXX-XX-XXX-XXXX) with NSN/stock context scoring.

detector-us-tcn-name = Transportation Control Number (TCN)
detector-us-tcn-description = 17-character Defense Transportation System tracking number requiring TCN context and VIN suppression.

detector-us-apo-fpo-dpo-name = US Military Postal Address (APO/FPO/DPO)
detector-us-apo-fpo-dpo-description = US Armed Forces overseas postal code (APO/FPO/DPO + AA/AE/AP + ZIP).

detector-us-phone-name = US Phone Number
detector-us-phone-description = North American Numbering Plan phone number calibrated with context, field, and price/timestamp suppression.

detector-us-full-name-name = US Full Name
detector-us-full-name-description = US person full name (TitleCase, ALL CAPS, and middle/first initials) backed by US name and stop-word dictionaries.

detector-us-address-name = US Street Address
detector-us-address-description = US street address anchored by street suffix, state code, and 5- or 9-digit ZIP code.
