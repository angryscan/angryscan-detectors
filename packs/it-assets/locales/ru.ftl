pack-name = ИТ-активы и учётные данные (ADS IT Assets)
pack-description = Детекторы сетевых адресов (IPv4/IPv6), криптографических хешей (MD5, SHA-1, SHA-256, SHA-384, SHA-512), сертификатов X.509 (PEM), логинов и паролей.

detector-net-ipv4-name = IPv4-адрес
detector-net-ipv4-description = Сетевой адрес IPv4 (октеты 0-255, с подавлением версий ПО и дат).

detector-net-ipv6-name = IPv6-адрес
detector-net-ipv6-description = Адрес IPv6 по RFC 4291, включая полную форму, сжатие :: и IPv4-mapped адреса.

detector-it-hash-md5-name = Хеш MD5
detector-it-hash-md5-description = 32-символьный шестнадцатеричный дайджест MD5 с проверкой качества последовательности и контекста.

detector-it-hash-sha1-name = Хеш SHA-1
detector-it-hash-sha1-description = 40-символьный шестнадцатеричный дайджест SHA-1 с проверкой качества последовательности и контекста.

detector-it-hash-sha256-name = Хеш SHA-256
detector-it-hash-sha256-description = 64-символьный шестнадцатеричный дайджест SHA-256 с проверкой качества последовательности.

detector-it-hash-sha384-name = Хеш SHA-384
detector-it-hash-sha384-description = 96-символьный шестнадцатеричный дайджест SHA-384 с проверкой качества последовательности.

detector-it-hash-sha512-name = Хеш SHA-512
detector-it-hash-sha512-description = 128-символьный шестнадцатеричный дайджест SHA-512 с проверкой качества последовательности.

detector-it-pem-certificate-name = Сертификат X.509 (PEM)
detector-it-pem-certificate-description = Сертификат X.509 в формате PEM с проверкой тела Base64 и совпадением заголовков BEGIN/END.

detector-auth-login-name = Логин / имя пользователя
detector-auth-login-description = Имя учётной записи, выявляемое по присваиванию ключ-значение, имени колонки или паре с паролем.

detector-auth-password-name = Пароль
detector-auth-password-description = Пароль учётной записи, выявляемый по присваиванию ключ-значение, колонке или паре с логином/email с отсевом плейсхолдеров.

detector-auth-password-combo-name = Пароль из комбо-пары
detector-auth-password-combo-description = Значение пароля в текстовых дампах формата email:password или email;password.
