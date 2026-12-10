pack-name = Secrets & API Keys (ADS Secrets)
pack-description = Detectors for PEM private keys, JWTs, cloud/CI/AI provider tokens (AWS, GCP, GitHub, GitLab, Slack, Stripe, OpenAI/Anthropic, npm, PyPI, Telegram), database connection URIs, and generic API keys.

detector-secret-pem-private-key-name = PEM Private Key
detector-secret-pem-private-key-description = PEM-encoded private key block (RSA, EC, OpenSSH, DSA, PKCS#8) with validated Base64 payload.

detector-secret-jwt-name = JSON Web Token (JWT)
detector-secret-jwt-description = Three-segment Base64URL JWT token with a valid JSON header containing an alg field.

detector-secret-aws-access-key-name = AWS Access Key ID
detector-secret-aws-access-key-description = Amazon Web Services IAM Access Key ID (AKIA/ASIA/AROA and related prefixes).

detector-secret-aws-secret-key-name = AWS Secret Access Key
detector-secret-aws-secret-key-description = 40-character AWS secret access key identified by key-value assignment or field context.

detector-secret-github-pat-name = GitHub Personal Access Token
detector-secret-github-pat-description = GitHub classic or fine-grained access token (ghp_, gho_, ghu_, ghs_, ghr_, github_pat_).

detector-secret-gitlab-pat-name = GitLab Access Token
detector-secret-gitlab-pat-description = GitLab personal, deploy, or runner token (glpat-, gldt-, glrt-).

detector-secret-slack-token-name = Slack API Token
detector-secret-slack-token-description = Slack workspace bot, user, or app-level token (xoxb-, xoxp-, xoxa-, xoxr-, xoxs-, xapp-).

detector-secret-stripe-key-name = Stripe Live API Key
detector-secret-stripe-key-description = Stripe live secret or restricted API key (sk_live_, rk_live_).

detector-secret-gcp-api-key-name = Google Cloud API Key
detector-secret-gcp-api-key-description = 39-character Google Cloud / Firebase API key starting with AIza.

detector-secret-telegram-bot-token-name = Telegram Bot Token
detector-secret-telegram-bot-token-description = Telegram Bot API token (numeric bot ID and 35-character secret) with context scoring.

detector-secret-openai-key-name = OpenAI / Anthropic API Key
detector-secret-openai-key-description = AI provider API key (sk-proj-, sk-svcacct-, sk-ant-).

detector-secret-npm-token-name = npm Access Token
detector-secret-npm-token-description = 40-character npm registry automation or granular access token (npm_).

detector-secret-pypi-token-name = PyPI API Token
detector-secret-pypi-token-description = Python Package Index upload API token (pypi-).

detector-secret-dsn-uri-name = Database Connection URI with Credentials
detector-secret-dsn-uri-description = Connection string URI (PostgreSQL, MySQL, MongoDB, Redis, AMQP, MSSQL, JDBC) containing embedded password credentials.

detector-secret-generic-api-key-name = Generic API Key / Bearer Token
detector-secret-generic-api-key-description = High-entropy secret token assigned to API key, bearer, or token keys with placeholder filtering.
