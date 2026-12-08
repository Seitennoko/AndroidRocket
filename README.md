# AndroidRocket

An Android network client that brings Shadowrocket-style operation logic to the mihomo core: a flat, cross-subscription server list, graphical per-node chain proxying, and user-defined groups and rules — all driven by dynamic configuration generation.

## Why

Clash-family clients organize servers per profile, with selections stored per group. Shadowrocket users expect the opposite: one flat server list across all subscriptions, exactly one current server, and groups/rules edited as parameters on a config page. AndroidRocket ports that operation model to Android by treating the generated YAML as output, not input:

- **Parameters in, config out.** Subscriptions are node sources only. The app stores parameters (subscriptions, own nodes, groups, rules, per-node "proxy through" chains) and regenerates a complete mihomo configuration on every change.
- **Global single selection.** Across all subscription and local nodes there is exactly one current server, matching the Shadowrocket model instead of per-group selections.
- **Graphical chain proxy.** Pick a front proxy per node in the UI; the generator emits `dialer-proxy` wiring, including provider-node cloning with exclude filters and loop detection.
- **Mapping, not rewriting.** Dynamic YAML only maps structure (direct → DIRECT, chain → dialer-proxy, groups/rules → generated sections). DNS, sniffing and TUN behavior come from the stock FlClash patch pipeline, verified field-by-field equivalent to a direct subscription import by diff tests.
- **Real controls only.** Every visible switch is wired to a real core mechanism; platform limits are footnoted, never faked. This includes the UDP page (forwarding, STUN blocking, allowed ports, timeout), on-demand connection helpers, and a rule tester that shows which rule a domain/IP hits and which node it exits through.
- **Shadowrocket config import.** `[Proxy Group]` and `[Rule]` sections of a Shadowrocket `app.conf` can be imported and edited as parameters.

## Interface languages

Traditional Chinese (Cantonese, Hong Kong wording) by default, plus Traditional Chinese (Taiwan), Japanese, English and Korean — every string covered in all five languages.

## Built on

Fork of [FlClash](https://github.com/chen08209/FlClash) (Flutter + mihomo core), GPL-3.0. Shadowrocket is a trademark of its respective owner; this project is an independent client inspired by its operation model and is not affiliated with it.

## Build

Requirements: Flutter ≥ 3.50, JDK 17, Android SDK 37, Go and Rust toolchains for the core.

```bash
git submodule update --init --recursive
flutter pub get
flutter build apk --split-per-abi --target-platform android-arm64
```

Release signing keys are supplied locally (`android/app/keystore.jks` plus `storePassword` / `keyAlias` / `keyPassword` in `android/local.properties`) or via CI secrets, and are not part of this repository. Without signing configuration the release build falls back to a debug-signed APK (with a `.dev` application-id suffix) suitable for local testing.

## License

GPL-3.0, same as the upstream FlClash project. See [LICENSE](LICENSE).
