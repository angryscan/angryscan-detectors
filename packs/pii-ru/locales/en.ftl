pack-name = Russian Personal Data (ADS PII RU)
pack-description = Detectors for Russian personal and organizational identifiers: INN, SNILS, OMS, OGRN/OGRNIP, OKPO, domestic passports, driver's licenses, OSAGO, license plates, cadastral numbers, bank accounts, names, addresses, phones, and official records.

detector-ru-inn-10-name = Russian Legal Entity INN (10-digit)
detector-ru-inn-10-description = 10-digit Russian corporate Taxpayer Identification Number (INN) validated by weighted mod-11 checksum.

detector-ru-inn-12-name = Russian Individual INN (12-digit)
detector-ru-inn-12-description = 12-digit Russian individual Taxpayer Identification Number (INN) validated by dual weighted mod-11 checksums.

detector-ru-snils-name = Russian SNILS
detector-ru-snils-description = 11-digit Russian individual pension insurance account number validated by mod-101/100 checksum.

detector-ru-oms-name = Russian OMS Medical Policy
detector-ru-oms-description = 16-digit Russian compulsory medical insurance policy number validated by Luhn checksum and OMS context scoring.

detector-ru-ogrn-name = Russian OGRN
detector-ru-ogrn-description = 13-digit Primary State Registration Number of a Russian legal entity validated by mod-11/10 checksum.

detector-ru-ogrnip-name = Russian OGRNIP
detector-ru-ogrnip-description = 15-digit Primary State Registration Number of a Russian sole proprietor validated by mod-13/10 checksum.

detector-ru-okpo-8-name = Russian OKPO (8-digit Legal Entity)
detector-ru-okpo-8-description = 8-digit Russian enterprise classifier code validated by two-pass mod-11 checksum and OKPO context.

detector-ru-okpo-10-name = Russian OKPO (10-digit Sole Proprietor)
detector-ru-okpo-10-description = 10-digit Russian sole proprietor classifier code validated by two-pass mod-11 checksum and OKPO context.

detector-ru-passport-name = Russian Domestic Passport
detector-ru-passport-description = Russian citizen domestic passport series and number (4-digit series and 6-digit number) with region validation and context scoring.

detector-ru-driver-license-name = Russian Driver's License
detector-ru-driver-license-description = 10-character Russian driver's license series and number requiring driver's license context or column metadata.

detector-ru-osago-name = Russian OSAGO Policy
detector-ru-osago-description = Russian compulsory motor liability insurance (OSAGO) policy with Cyrillic/Latin series and 10-digit number.

detector-ru-vehicle-reg-name = Russian Vehicle Registration Plate
detector-ru-vehicle-reg-description = Russian vehicle license plate (with or without space before region code) across Cyrillic and homoglyph Latin characters.

detector-ru-cadastral-name = Russian Cadastral Number
detector-ru-cadastral-description = Russian real estate cadastral identifier (XX:XX:XXXXXX(X):X..XXXXXX) with district range check (01..91).

detector-ru-bank-account-name = Russian Individual Bank Account
detector-ru-bank-account-description = 20-digit Russian individual bank/deposit account number with valid currency code (OKV) validation.

detector-ru-bank-account-le-name = Russian Corporate Bank Account
detector-ru-bank-account-le-description = 20-digit Russian legal entity/correspondent bank account number with valid currency code (OKV) validation.

detector-ru-sberbook-name = Russian Sberbank Savings Book
detector-ru-sberbook-description = 20-digit Sberbank savings book number (423XX...) detected with savings book context or column metadata.

detector-ru-legal-entity-name-name = Russian Legal Entity Name
detector-ru-legal-entity-name-description = Russian legal entity name anchored by organizational form (OOO, PAO, AO, IP, etc.) supporting quoted and unquoted names.

detector-ru-full-name-name = Russian Full Name (FIO)
detector-ru-full-name-description = Russian full name (TitleCase, ALL CAPS, and initials) matched via surname/patronymic suffixes, first-name FST, and stop-word filtering.

detector-ru-address-name = Russian Street Address
detector-ru-address-description = Russian postal/street address anchored by city/street and building markers, supporting numbered street names.

detector-ru-phone-name = Russian Phone Number
detector-ru-phone-description = Russian mobile or landline telephone number (+7/8) calibrated with context, column, and price/timestamp suppression.

detector-ru-birth-date-name = Date of Birth (RU)
detector-ru-birth-date-description = Gregorian calendar date (1900..2026) detected strictly with birth date context or column metadata.

detector-ru-death-date-name = Date of Death (RU)
detector-ru-death-date-description = Gregorian calendar date (1900..2026) detected strictly with death date context or column metadata.

detector-ru-certificate-zags-name = Russian Civil Registry Certificate (ZAGS)
detector-ru-certificate-zags-description = Russian civil registry certificate number combining Roman numeral series, Cyrillic letters, and 6-digit number.

detector-ru-military-id-name = Russian Military ID
detector-ru-military-id-description = Russian military service ID (2 Cyrillic letters and 7 digits) requiring military ID context or column metadata.

detector-ru-military-rank-name = Russian Military Rank
detector-ru-military-rank-description = Russian military and naval rank phrase detected using stemmed Russian dictionary matching.

detector-ru-residence-permit-name = Russian Residence Permit (VNZh)
detector-ru-residence-permit-description = Russian residence permit series and number requiring residence permit context or column metadata.

detector-ru-education-doc-name = Russian Education Document
detector-ru-education-doc-description = Russian diploma or school certificate number requiring education document context or column metadata.

detector-ru-education-license-name = Russian Education License
detector-ru-education-license-description = Rosobrnadzor educational institution license identifier (L035-XXXXX-XX/XXXXXXXX).

detector-ru-education-level-name = Russian Education Level
detector-ru-education-level-description = Russian formal education level or degree phrase detected via stemmed dictionary matching without common-word false positives.

detector-ru-exec-doc-name = Russian Enforcement Proceeding Number (FSSP)
detector-ru-exec-doc-description = Russian Federal Bailiff Service enforcement proceeding or writ of execution identifier.

detector-ru-state-reg-contract-name = Russian State Contract / Rosreestr Registration
detector-ru-state-reg-contract-description = Russian state procurement IKZ (44-FZ) or Rosreestr state contract registration number detected with procurement/registry context.

detector-ru-marital-status-name = Marital Status (RU)
detector-ru-marital-status-description = Russian marital status phrase detected via stemmed dictionary with context/cell calibration.

detector-ru-identity-doc-type-name = Identity Document Type (RU)
detector-ru-identity-doc-type-description = Russian identity document type designation detected via stemmed dictionary matching.

detector-ru-security-affiliation-name = Russian Security Agency Affiliation
detector-ru-security-affiliation-description = Russian security or law enforcement agency affiliation (FSB, MVD, FSO, SVR, etc.) detected via stemmed dictionary matching.
