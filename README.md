# Angry Data Scanner Detectors

Declarative PII and secret detector knowledge base for Angry Data Scanner (ADS).

## Layout

- `detectors/` — YAML detector definitions (`DetectorIR`, linear `Pattern IR`, validators, scoring weights, mandatory TP/FP test vectors).
- `dictionaries/` — Lookup tables (BIN prefixes, FST dictionaries).
- `locales/` — Project Fluent (`.ftl`) localization bundles (`ru.ftl`, `en.ftl`).

## Validation & Pack Build

Requires the `ads-pack-dev` tool from the `angryscan` repository:

```bash
cargo run --manifest-path ../angryscan/Cargo.toml -p ads-pack --bin ads-pack-dev -- validate --dir .
cargo run --manifest-path ../angryscan/Cargo.toml -p ads-pack --bin ads-pack-dev -- build --dir . --out /tmp/detectors.adspack
```

## License

Licensed under the [Apache License, Version 2.0](LICENSE).
