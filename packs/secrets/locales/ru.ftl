pack-name = Секреты и ключи доступа (ADS Secrets)
pack-description = Детекторы закрытых ключей PEM, JWT-токенов, облачных и CI/CD-секретов (AWS, GCP, GitHub, GitLab, Slack, Stripe, OpenAI/Anthropic, npm, PyPI, Telegram), строк подключения к БД и общих API-ключей.

detector-secret-pem-private-key-name = Закрытый ключ PEM
detector-secret-pem-private-key-description = Блок закрытого ключа в формате PEM (RSA, EC, OpenSSH, DSA, PKCS#8) с проверкой тела Base64.

detector-secret-jwt-name = JSON Web Token (JWT)
detector-secret-jwt-description = Трёхсегментный токен JWT в Base64URL с валидным JSON-заголовком и полем alg.

detector-secret-aws-access-key-name = Идентификатор ключа доступа AWS
detector-secret-aws-access-key-description = Идентификатор ключа доступа AWS IAM (префиксы AKIA, ASIA, AROA и др.).

detector-secret-aws-secret-key-name = Секретный ключ AWS
detector-secret-aws-secret-key-description = 40-символьный секретный ключ AWS, выявляемый по присваиванию или имени колонки.

detector-secret-github-pat-name = Токен доступа GitHub
detector-secret-github-pat-description = Персональный или fine-grained токен GitHub (ghp_, gho_, ghu_, ghs_, ghr_, github_pat_).

detector-secret-gitlab-pat-name = Токен доступа GitLab
detector-secret-gitlab-pat-description = Персональный, deploy или runner токен GitLab (glpat-, gldt-, glrt-).

detector-secret-slack-token-name = API-токен Slack
detector-secret-slack-token-description = Токен бота, пользователя или приложения Slack (xoxb-, xoxp-, xoxa-, xoxr-, xoxs-, xapp-).

detector-secret-stripe-key-name = Боевой ключ Stripe
detector-secret-stripe-key-description = Боевой секретный или ограниченный ключ Stripe (sk_live_, rk_live_).

detector-secret-gcp-api-key-name = API-ключ Google Cloud
detector-secret-gcp-api-key-description = 39-символьный ключ API Google Cloud / Firebase с префиксом AIza.

detector-secret-telegram-bot-token-name = Токен Telegram-бота
detector-secret-telegram-bot-token-description = Токен Telegram Bot API (числовой ID и 35-символьный секрет) с контекстным скорингом.

detector-secret-openai-key-name = API-ключ OpenAI / Anthropic
detector-secret-openai-key-description = Ключ доступа к API ИИ-провайдеров (sk-proj-, sk-svcacct-, sk-ant-).

detector-secret-npm-token-name = Токен доступа npm
detector-secret-npm-token-description = 40-символьный токен реестра пакетов npm (npm_).

detector-secret-pypi-token-name = API-токен PyPI
detector-secret-pypi-token-description = Токен публикации пакетов в PyPI (pypi-).

detector-secret-dsn-uri-name = Строка подключения к БД с паролем
detector-secret-dsn-uri-description = URI подключения (PostgreSQL, MySQL, MongoDB, Redis, AMQP, MSSQL, JDBC) с учётными данными.

detector-secret-generic-api-key-name = Общий API-ключ / Bearer-токен
detector-secret-generic-api-key-description = Высокоэнтропийный секретный токен в полях api_key, bearer и token с отсевом плейсхолдеров.
