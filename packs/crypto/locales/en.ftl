pack-name = Cryptocurrency & Seed Phrases (ADS Crypto)
pack-description = Detectors for cryptocurrency wallet addresses (Bitcoin, Ethereum, Litecoin, TRON, Dogecoin, Bitcoin Cash, XRP, Dash, Zcash, Terra, Tezos, TON) and BIP-39 mnemonic seed phrases.

detector-crypto-wallet-btc-base58-name = Bitcoin Base58Check Address
detector-crypto-wallet-btc-base58-description = Legacy P2PKH (1...) and P2SH (3...) Bitcoin address validated with double-SHA-256 Base58Check.

detector-crypto-wallet-btc-bech32-name = Bitcoin Bech32 / Taproot Address
detector-crypto-wallet-btc-bech32-description = Native SegWit (bc1q) and Taproot (bc1p) Bitcoin address validated with Bech32/Bech32m checksum.

detector-crypto-wallet-eth-name = Ethereum Address
detector-crypto-wallet-eth-description = 40-hex-character 0x-prefixed Ethereum/EVM address calibrated with sequence quality and context scoring.

detector-crypto-wallet-ltc-legacy-name = Litecoin Legacy Address
detector-crypto-wallet-ltc-legacy-description = Legacy L- and M-prefixed Litecoin address validated with Base58Check checksum.

detector-crypto-wallet-ltc-bech32-name = Litecoin Bech32 Address
detector-crypto-wallet-ltc-bech32-description = Native SegWit Litecoin address (ltc1...) validated with Bech32 checksum.

detector-crypto-wallet-trx-name = TRON Address
detector-crypto-wallet-trx-description = 34-character T-prefixed TRON / TRC-20 wallet address validated with Base58Check checksum.

detector-crypto-wallet-doge-name = Dogecoin Address
detector-crypto-wallet-doge-description = 34-character Dogecoin wallet address validated with Base58Check checksum.

detector-crypto-wallet-bch-name = Bitcoin Cash CashAddr Address
detector-crypto-wallet-bch-description = Bitcoin Cash CashAddr address (with or without bitcoincash: prefix) validated with 40-bit polymod checksum.

detector-crypto-wallet-xrp-name = XRP (Ripple) Address
detector-crypto-wallet-xrp-description = Ripple r-prefixed wallet address validated with Ripple-alphabet Base58Check checksum.

detector-crypto-wallet-dash-name = Dash Address
detector-crypto-wallet-dash-description = 34-character Dash wallet address validated with Base58Check checksum.

detector-crypto-wallet-zcash-name = Zcash Transparent Address
detector-crypto-wallet-zcash-description = 35-character Zcash t1/t3 address validated with Base58Check checksum.

detector-crypto-wallet-terra-name = Terra Bech32 Address
detector-crypto-wallet-terra-description = 44-character Terra wallet address (terra1...) validated with Bech32 checksum.

detector-crypto-wallet-tezos-name = Tezos Address
detector-crypto-wallet-tezos-description = 36-character Tezos implicit or contract address (tz1/tz2/tz3/KT1) validated with Base58Check checksum.

detector-crypto-wallet-ton-name = TON User-Friendly Address
detector-crypto-wallet-ton-description = 48-character Base64/Base64URL TON wallet address (EQ/UQ/kQ/0Q) validated with CRC-16/XMODEM checksum.

detector-crypto-bip39-seed-name = BIP-39 Mnemonic Seed Phrase
detector-crypto-bip39-seed-description = 12-, 15-, 18-, 21-, or 24-word English BIP-39 recovery seed phrase validated against the 2048-word dictionary and SHA-256 checksum.
