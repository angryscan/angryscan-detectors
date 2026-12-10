pack-name = IT Assets & Credentials (ADS IT Assets)
pack-description = Detectors for network addresses (IPv4/IPv6), cryptographic digests (MD5, SHA-1, SHA-256, SHA-384, SHA-512), PEM X.509 certificates, logins, and passwords.

detector-net-ipv4-name = IPv4 Address
detector-net-ipv4-description = Dotted-quad IPv4 network address (octets 0-255, with version and date suppression).

detector-net-ipv6-name = IPv6 Address
detector-net-ipv6-description = RFC 4291 IPv6 address including full, :: compressed, and IPv4-mapped forms.

detector-it-hash-md5-name = MD5 Hash
detector-it-hash-md5-description = 32-character hexadecimal MD5 digest calibrated with structural quality and context scoring.

detector-it-hash-sha1-name = SHA-1 Hash
detector-it-hash-sha1-description = 40-character hexadecimal SHA-1 digest calibrated with structural quality and context scoring.

detector-it-hash-sha256-name = SHA-256 Hash
detector-it-hash-sha256-description = 64-character hexadecimal SHA-256 digest validated for structural quality.

detector-it-hash-sha384-name = SHA-384 Hash
detector-it-hash-sha384-description = 96-character hexadecimal SHA-384 digest validated for structural quality.

detector-it-hash-sha512-name = SHA-512 Hash
detector-it-hash-sha512-description = 128-character hexadecimal SHA-512 digest validated for structural quality.

detector-it-pem-certificate-name = PEM X.509 Certificate
detector-it-pem-certificate-description = PEM-encoded X.509 or trusted certificate block with validated Base64 payload and matching footer.

detector-auth-login-name = Login / Username
detector-auth-login-description = Account username detected via key-value assignment, column metadata, or password peer correlation.

detector-auth-password-name = Password
detector-auth-password-description = Account password detected via key-value assignment, column metadata, or peer identity correlation with placeholder filtering.

detector-auth-password-combo-name = Credential Combo Password
detector-auth-password-combo-description = Password portion of delimited email:password or email;password credential dump pairs.
