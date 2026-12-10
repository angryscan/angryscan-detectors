pack-name = Персональные данные РФ (ADS PII RU)
pack-description = Детекторы российских персональных данных и реквизитов: ИНН, СНИЛС, ОМС, ОГРН/ОГРНИП, ОКПО, паспорта, ВУ, ОСАГО, госномеров ТС, кадастровых номеров, банковских счетов, ФИО, адресов, телефонов и документов.

detector-ru-inn-10-name = ИНН юридического лица (10 цифр)
detector-ru-inn-10-description = 10-значный идентификационный номер налогоплательщика (ЮЛ) с проверкой взвешенной контрольной суммы по модулю 11.

detector-ru-inn-12-name = ИНН физического лица (12 цифр)
detector-ru-inn-12-description = 12-значный ИНН физического лица / ИП с проверкой двух контрольных разрядов по модулю 11.

detector-ru-snils-name = СНИЛС
detector-ru-snils-description = 11-значный страховой номер индивидуального лицевого счёта с проверкой контрольного числа по модулю 101/100.

detector-ru-oms-name = Полис ОМС
detector-ru-oms-description = 16-значный номер полиса обязательного медицинского страхования с проверкой Луна и контекста ОМС.

detector-ru-ogrn-name = ОГРН
detector-ru-ogrn-description = 13-значный основной государственный регистрационный номер юридического лица с проверкой по модулю 11/10.

detector-ru-ogrnip-name = ОГРНИП
detector-ru-ogrnip-description = 15-значный основной государственный регистрационный номер ИП с проверкой по модулю 13/10.

detector-ru-okpo-8-name = ОКПО юридического лица (8 цифр)
detector-ru-okpo-8-description = 8-значный код ОКПО организации с двухпроходной контрольной суммой по модулю 11 и контекстом ОКПО.

detector-ru-okpo-10-name = ОКПО ИП (10 цифр)
detector-ru-okpo-10-description = 10-значный код ОКПО индивидуального предпринимателя с двухпроходной контрольной суммой и контекстом ОКПО.

detector-ru-passport-name = Паспорт гражданина РФ
detector-ru-passport-description = Серия и номер паспорта РФ (4 цифры серии и 6 цифр номера) с проверкой кода региона и контекста.

detector-ru-driver-license-name = Водительское удостоверение РФ
detector-ru-driver-license-description = 10-символьный номер водительского удостоверения РФ, выявляемый при наличии контекста ВУ или колонки.

detector-ru-osago-name = Полис ОСАГО
detector-ru-osago-description = Номер полиса ОСАГО с кириллической или латинской серией и 10-значным номером.

detector-ru-vehicle-reg-name = Государственный регистрационный знак ТС (РФ)
detector-ru-vehicle-reg-description = Госномер автомобиля РФ (со слитным или раздельным регионом) с поддержкой кириллицы и допустимой латиницы.

detector-ru-cadastral-name = Кадастровый номер РФ
detector-ru-cadastral-description = Кадастровый номер объекта недвижимости (XX:XX:XXXXXX(X):X..XXXXXX) с проверкой округа 01..91.

detector-ru-bank-account-name = Банковский счёт физического лица (РФ)
detector-ru-bank-account-description = 20-значный лицевой/депозитный счёт физлица (408/423/426) с проверкой кода валюты ОКВ.

detector-ru-bank-account-le-name = Расчётный счёт юридического лица (РФ)
detector-ru-bank-account-le-description = 20-значный расчётный или корреспондентский счёт организации с проверкой кода валюты ОКВ.

detector-ru-sberbook-name = Номер сберегательной книжки
detector-ru-sberbook-description = 20-значный номер сберкнижки (423XX...), выявляемый по контексту сберкнижки или имени колонки.

detector-ru-legal-entity-name-name = Наименование юридического лица (РФ)
detector-ru-legal-entity-name-description = Наименование организации или ИП с ОПФ (ООО, ПАО, АО, ИП и др.), поддерживающее кавычки и некавыченный формат.

detector-ru-full-name-name = ФИО (РФ)
detector-ru-full-name-description = Полное имя на русском языке (включая имена на -а/-я/-ь, КАПС и инициалы) со словарями имён и стоп-слов.

detector-ru-address-name = Почтовый адрес (РФ)
detector-ru-address-description = Адрес на русском языке с якорными маркерами города/улицы и дома, включая улицы с цифрами в названии.

detector-ru-phone-name = Телефонный номер (РФ)
detector-ru-phone-description = Российский телефонный номер (+7/8) с калибровкой контекста, колонок и подавлением цен/дат.

detector-ru-birth-date-name = Дата рождения (РФ)
detector-ru-birth-date-description = Календарная дата (1900..2026), выявляемая строго при наличии контекста или колонки даты рождения.

detector-ru-death-date-name = Дата смерти (РФ)
detector-ru-death-date-description = Календарная дата (1900..2026), выявляемая строго при наличии контекста или колонки даты смерти.

detector-ru-certificate-zags-name = Свидетельство ЗАГС
detector-ru-certificate-zags-description = Номер свидетельства ЗАГС (римская серия, две кириллические буквы и 6-значный номер).

detector-ru-military-id-name = Военный билет / УЛВ
detector-ru-military-id-description = Номер военного билета (две кириллические буквы и 7 цифр), выявляемый по контексту или колонке.

detector-ru-military-rank-name = Воинское звание
detector-ru-military-rank-description = Наименование воинского или флотского звания по словоформенному словарю.

detector-ru-residence-permit-name = Вид на жительство (ВНЖ)
detector-ru-residence-permit-description = Серия и номер вида на жительство в РФ, выявляемые по контексту ВНЖ или имени колонки.

detector-ru-education-doc-name = Документ об образовании (РФ)
detector-ru-education-doc-description = Серия и номер диплома или аттестата, выявляемые по контексту документа об образовании или колонке.

detector-ru-education-license-name = Лицензия на образовательную деятельность
detector-ru-education-license-description = Регистрационный номер лицензии Рособрнадзора на образовательную деятельность (Л035-XXXXX-XX/XXXXXXXX).

detector-ru-education-level-name = Уровень образования (РФ)
detector-ru-education-level-description = Наименование уровня образования по словоформенному словарю с защитой от ложных срабатываний.

detector-ru-exec-doc-name = Номер исполнительного производства (ФССП)
detector-ru-exec-doc-description = Идентификатор исполнительного производства или исполнительного документа ФССП.

detector-ru-state-reg-contract-name = Номер госконтракта / ИКЗ / госрегистрации
detector-ru-state-reg-contract-description = Идентификационный код закупки (44-ФЗ) или номер госрегистрации договора с контекстом госконтракта.

detector-ru-marital-status-name = Семейное положение
detector-ru-marital-status-description = Сведения о семейном положении по словоформенному словарю с контекстно-табличной калибровкой.

detector-ru-identity-doc-type-name = Вид документа, удостоверяющего личность
detector-ru-identity-doc-type-description = Наименование вида документа, удостоверяющего личность, по словоформенному словарю.

detector-ru-security-affiliation-name = Принадлежность к силовым ведомствам
detector-ru-security-affiliation-description = Упоминание силовых ведомств и спецслужб РФ (ФСБ, МВД, ФСО, СВР и др.) по словоформенному словарю.
