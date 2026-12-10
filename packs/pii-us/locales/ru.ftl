pack-name = Персональные данные США (ADS PII US)
pack-description = Детекторы персональных данных и государственных идентификаторов США: SSN, ITIN, EIN, NPI, ABA RTN, водительских удостоверений, Medicare MBI, паспортов, виз, номеров USCIS/SEVIS/DoD, телефонов, имён и почтовых адресов.

detector-us-ssn-name = Номер социального страхования США (SSN)
detector-us-ssn-description = 9-значный номер социального страхования США с проверкой диапазонов area, group и serial.

detector-us-itin-name = Индивидуальный налоговый номер США (ITIN)
detector-us-itin-description = 9-значный налоговый номер IRS ITIN (9XX-50..99-XXXX), выявляемый по налоговому контексту или колонке.

detector-us-ein-name = Идентификатор работодателя США (EIN)
detector-us-ein-description = 9-значный идентификатор работодателя IRS (XX-XXXXXXX) с проверкой валидных префиксов и налоговым контекстом.

detector-us-npi-name = Идентификатор медпровайдера США (NPI)
detector-us-npi-description = 10-значный идентификатор CMS NPI с проверкой алгоритмом Луна с префиксом 80840.

detector-us-rtn-name = Банковский маршрутный номер США (ABA RTN)
detector-us-rtn-description = 9-значный маршрутный номер банка США с проверкой префикса ФРС и взвешенной контрольной суммы по модулю 10.

detector-us-driver-license-name = Водительское удостоверение США
detector-us-driver-license-description = Номер водительского удостоверения штатов США в многоформатном представлении с проверкой контекста.

detector-us-medicare-mbi-name = Идентификатор Medicare США (MBI)
detector-us-medicare-mbi-description = 11-символьный идентификатор CMS Medicare с исключением запрещённых букв S, L, O, I, B, Z.

detector-us-passport-name = Паспорт США
detector-us-passport-description = Номер паспорта США (9 цифр или буква + 8 цифр), выявляемый строго при наличии паспортного контекста или колонки.

detector-us-visa-name = Виза США
detector-us-visa-description = Номер визы США, выявляемый строго по визовому контексту с подавлением упоминаний банковских карт.

detector-us-uscis-name = Номер дела USCIS
detector-us-uscis-description = 13-символьный номер дела USCIS с префиксом сервисного центра (EAC, WAC, LIN, SRC, NBC, MSC, IOE).

detector-us-sevis-name = Идентификатор SEVIS
detector-us-sevis-description = 11-символьный идентификатор студенческой визовой системы SEVIS (N + 10 цифр) с профильным контекстом.

detector-us-alien-reg-name = Регистрационный номер иностранца США (A-Number)
detector-us-alien-reg-description = 7–9-значный идентификатор DHS/USCIS с префиксом A и контекстной проверкой.

detector-us-dod-id-name = Идентификатор Минобороны США (DoD ID / EDIPI)
detector-us-dod-id-description = 10-значный идентификатор персонала Минобороны США, выявляемый строго по контексту DoD/EDIPI.

detector-us-nsn-name = Складской номер НАТО / США (NSN)
detector-us-nsn-description = 13-значный номенклатурный номер NSN (XXXX-XX-XXX-XXXX) с проверкой контекста.

detector-us-tcn-name = Транспортный контрольный номер (TCN)
detector-us-tcn-description = 17-символьный идентификатор отправления DTS, выявляемый строго по контексту TCN с подавлением VIN.

detector-us-apo-fpo-dpo-name = Военный почтовый адрес США (APO/FPO/DPO)
detector-us-apo-fpo-dpo-description = Зарубежный военный почтовый адрес США (APO/FPO/DPO + AA/AE/AP + индекс).

detector-us-phone-name = Телефонный номер США
detector-us-phone-description = Телефонный номер плана NANP с калибровкой контекста, колонок и подавлением цен/дат.

detector-us-full-name-name = Имя и фамилия (США)
detector-us-full-name-description = Полное имя на английском языке (TitleCase, КАПС и инициалы) на словарях имён, фамилий и стоп-слов.

detector-us-address-name = Почтовый адрес США
detector-us-address-description = Почтовый адрес США с проверкой типа улицы, кода штата и 5- или 9-значного ZIP-индекса.
