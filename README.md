# Angry Data Scanner Detectors

Declarative PII, financial, IT-asset, crypto, and secret detector knowledge base for Angry Data Scanner (ADS), organized into 8 modular `.adspack` bundles covering **103** detectors.

## Repository Layout

- `packs/<dir>/` — Modular detector packs:
  - `packs/finance` (`ads.finance`, 4 detectors) — payment cards (`card.pan`, `card.cvv`), `finance.iban`, `finance.lei`
  - `packs/it-assets` (`ads.it-assets`, 11 detectors) — `net.ipv4`, RFC 4291 `net.ipv6`, hashes (`md5`, `sha1`, `sha256`, `sha384`, `sha512`), `it.pem_certificate`, `auth.login`, `auth.password`, `auth.password_combo`
  - `packs/secrets` (`ads.secrets`, 15 detectors) — PEM private keys, JWTs, cloud/CI/API tokens (AWS, GitHub, GitLab, Slack, Stripe, GCP, OpenAI, npm, PyPI, Telegram), DSN URIs, and `secret.generic_api_key`
  - `packs/crypto` (`ads.crypto`, 15 detectors) — 14 cryptocurrency wallet formats (`btc_base58`, `btc_bech32`, `eth`, `ltc_legacy`, `ltc_bech32`, `trx`, `doge`, `bch`, `xrp`, `dash`, `zcash`, `terra`, `tezos`, `ton`) and `crypto.bip39_seed`
  - `packs/pii-global` (`ads.pii.global`, 4 detectors) — `pii.email`, `pii.geo_coords`, `pii.vin`, `pii.social_user_id`
  - `packs/pii-ru` (`ads.pii.ru`, 34 detectors) — Russian PII and organizational identifiers (`ru.inn.10`, `ru.inn.12`, `ru.snils`, `ru.oms`, `ru.ogrn`, `ru.ogrnip`, `ru.okpo.8`, `ru.okpo.10`, `ru.passport`, `ru.driver_license`, `ru.osago`, `ru.vehicle_reg`, `ru.cadastral`, bank accounts, `ru.legal_entity_name`, `ru.full_name`, `ru.address`, `ru.phone`, dates, ZAGS, FSSP, and phrase dictionaries)
  - `packs/pii-us` (`ads.pii.us`, 19 detectors) — US PII and identifiers (`us.ssn`, `us.itin`, `us.ein`, `us.npi`, `us.rtn`, `us.driver_license`, `us.medicare_mbi`, `us.passport`, `us.visa`, `us.uscis`, `us.sevis`, `us.alien_reg`, `us.dod_id`, `us.nsn`, `us.tcn`, `us.apo_fpo_dpo`, `us.phone`, `us.full_name`, `us.address`)
  - `packs/pii-cn` (`ads.pii.cn`, 1 detector) — `cn.rin` (GB 11643 Mod 11-2 + calendar birth-date validation)
- Inside each `packs/<dir>/`:
  - `pack.toml` — Pack manifest (`pack_id`, `pack_version`, `min_engine_abi`)
  - `detectors/*.yaml` — Declarative `DetectorIR` specs (`pattern`, `boundary`, `recognizer`, `validators`, `scoring`, mandatory `tests.tp`/`tests.fp`)
  - `dictionaries/` — Lookup tables (BIN prefixes, name/phrase dictionaries, BIP-39 wordlist)
  - `locales/` — Project Fluent (`.ftl`) localization bundles (`ru.ftl`, `en.ftl`)
- `keys/` — Tracked Ed25519 trust-anchor public keys (`keys/*.pub`, 64-char hex keys; `#` comments and blank lines are ignored):
  - `keys/official.pub` — Official release signing public key
  - Additional `keys/*.pub` files may be committed for key rotation, co-maintainers, or fork/third-party releases
- `corpus/` — 100% synthetic labeled JSONL regression and calibration corpus in 4 slices (zero real PII of living individuals):
  - `corpus/01_prose_ru_en.jsonl` — Connected RU/EN prose covering context-dependent rules, Cyrillic edge cases, `HighRecall` thresholds, US/Global/CN identifiers, and crypto wallets/seeds
  - `corpus/02_tables.jsonl` — Structured table records (`medium: "record"`) with damping column headers (`price`, `amount`, `timestamp`, `order_timestamp`, `created_at`, `order_id`, `sku`), cross-pack disambiguation on composite column names, order-independent 1-hop `peer_detector_weights`, and headerless CSV-style rows
  - `corpus/03_configs_json_combo.jsonl` — JSON objects, `.env` secrets, PEM blocks, JWTs, IPv4/IPv6 mapping (`::ffff:192.0.2.1` as `net.ipv6`), and credential combo dumps (`email:password`)
  - `corpus/04_negative_traps.jsonl` — Strict negative traps (`FP == 0`): placeholder/example secrets, invalid IPs/versions/timestamps, non-PII prose, palindromes, and invalid checksums

## CLI Workflow (`angryscan pack`)

All pack management, validation, signing, testing, export, and benchmarking commands are provided by the `angryscan` CLI (`ads-cli` in the `angryscan` repository):

```bash
# Build the CLI once (from angryscan-detectors/, with angryscan/ checked out alongside it)
cargo build --manifest-path ../angryscan/Cargo.toml -p ads-cli
CLI=../angryscan/target/debug/angryscan

# 1. Validate all 8 packs (L0 schema/pattern/dictionary gate + L1 engine gate on all TP/FP vectors)
"$CLI" pack validate --dir packs

# 2. Generate a shared Ed25519 signing keypair
mkdir -p dist
"$CLI" pack keygen --signing-key-out dist/dev.key --pubkey-out dist/dev.pub

# 3. Build and sign all 8 .adspack bundles with the same signing key (or --ephemeral-dev-key for single-pack dev builds)
for pair in \
  finance:ads.finance \
  it-assets:ads.it-assets \
  secrets:ads.secrets \
  crypto:ads.crypto \
  pii-global:ads.pii.global \
  pii-ru:ads.pii.ru \
  pii-us:ads.pii.us \
  pii-cn:ads.pii.cn; do
  dir="${pair%%:*}"
  id="${pair##*:}"
  "$CLI" pack build --dir "packs/$dir" --out "dist/$id.adspack" --signing-key dist/dev.key
done

# 4. Run cross-pack Precision/Recall/F1 verification on the JSONL corpus (requires FN == 0, blocking FP == 0, and 100% detector coverage)
"$CLI" pack test --packs dist/*.adspack --pubkey dist/dev.pub --corpus corpus --require-full-coverage

# Multi-key verification using a trust directory (loads all keys/*.pub) or repeated --pubkey flags
"$CLI" pack test --packs dist/*.adspack --pubkey keys/ --corpus corpus --require-full-coverage
"$CLI" pack test --packs dist/*.adspack --pubkey keys/official.pub --pubkey dist/dev.pub --corpus corpus --require-full-coverage

# 5. Inspect pack metadata and detector flags (e.g. requires_context)
"$CLI" pack inspect dist/ads.pii.ru.adspack --pubkey dist/dev.pub --format text

# 6. Export L0 Pattern IR to a target regex dialect (rust_regex, vectorscan, re2, pcre2, postgresql, clickhouse)
"$CLI" pack export dist/ads.finance.adspack --pubkey dist/dev.pub --dialect vectorscan --format json

# 7. Benchmark multi-pack DetectionPlan throughput on an input file
"$CLI" pack bench --packs dist/*.adspack --pubkey dist/dev.pub --input corpus/01_prose_ru_en.jsonl --iterations 5
```

> Tracked trust-anchor public keys in `keys/*.pub` (including `keys/official.pub`) **may** be committed. Do **not** commit generated `dist/*.adspack`, `dist/*.pub`, or any private `*.key` files.

### Multi-Key Trust (`keys/*.pub` & `ADS_BUILTIN_PUBKEY_HEX`)

`angryscan` supports multiple trusted Ed25519 public keys so official releases, rotated keys, co-maintainers, and forks/third-party pack authors can coexist:

- **Runtime CLI (`--pubkey`):** Pass a `.pub` file (containing one or more 64-hex keys), a directory of `*.pub` files such as `keys/`, or repeat `--pubkey` (for example, `--pubkey keys/official.pub --pubkey custom.pub`).
- **Compile-time built-in keys (`ADS_BUILTIN_PUBKEY_HEX`):** When building `angryscan` (`ads-pack`), `ADS_BUILTIN_PUBKEY_HEX` accepts a list of 64-char hex Ed25519 public keys separated by `,`, `;`, spaces, or newlines (for example, combining `keys/official.pub` with fork or third-party author keys). Duplicate keys are deduplicated by `key_id`.

## Quality Calibration & External Benchmark Corpora

CI enforces `angryscan pack validate`, ephemeral-key `angryscan pack build` of all 8 `<pack_id>.adspack` bundles, and `angryscan pack test --corpus corpus --require-full-coverage` (`FN == 0` on all expected detections, `FP == 0` on all negative traps and `forbidden_detectors`).

For extended offline Precision/Recall/F1 calibration and regression evaluation (optional external datasets that are **not** bundled into release `.adspack` artifacts), the following public benchmarks are recommended:

- [`redmadrobot-rnd/pii_benchmark`](https://github.com/redmadrobot-rnd/pii_benchmark) — Russian-language PII evaluation benchmark
- [`hivetrace/pii-bench`](https://huggingface.co/datasets/hivetrace/pii-bench) — multilingual / Russian PII benchmark
- [`microsoft/presidio-research`](https://github.com/microsoft/presidio-research) — English/global PII evaluation sets
- Apache-2.0 slices of `pii-masking-200k` — permissive structured/unstructured PII masking datasets
- `SecretBench` — credential and secret false-positive/true-positive calibration benchmark

## License

Licensed under the [Apache License, Version 2.0](LICENSE).
