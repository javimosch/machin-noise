# machin-noise

A **[Noise Protocol Framework](https://noiseprotocol.org) XX handshake** implemented in **[machin](https://github.com/javimosch/machin)** (MFL). It does `Noise_XX_25519_AESGCM_SHA256` — the exact handshake **WhatsApp** wraps its connection in — entirely on machin's `bytes` type and OpenSSL-backed crypto builtins. Single native binary.

Part of [**awesome-machin**](https://github.com/javimosch/awesome-machin) — the machin ecosystem.

## Why it exists (dogfooding)

This is the **transport-encryption layer** for a native WhatsApp client written in machin — and a proof that machin's binary stack is complete enough to implement a real cryptographic protocol with **no new builtins**. It composes:

- **`bytes`** (v0.34) — NUL-safe binary state, held in a `bytes`-typed `struct` (v0.37)
- **crypto** (v0.35) — `x25519_pub`/`x25519_shared`, `aes_gcm_encrypt`/`decrypt`, `hkdf_sha256`, `sha256_bytes`

The full Noise `CipherState` / `SymmetricState` / `HandshakeState` machinery (MixKey, MixHash, EncryptAndHash, Split, the XX message patterns) is plain MFL.

## Build & run

Needs the [machin](https://github.com/javimosch/machin) compiler (v0.40.0+) on `PATH` and a C compiler.

```bash
./build.sh          # → ./machin-noise
./machin-noise      # run the loopback self-test
```

```
$ machin-noise
machin-noise: Noise_XX_25519_AESGCM_SHA256 loopback self-test

handshake hashes agree:        true
initiator learned resp static: true
responder learned init static: true
transport keys agree:          true
initiator -> responder:        true
responder -> initiator:        true

handshake hash: 82f329…
```

## What it proves

The self-test runs **both ends in-process** through the 3-message XX handshake (`→ e`, `← e,ee,s,es`, `→ s,se`) and checks:

- both sides compute the **same transcript hash** `h` (so every Mix step matched),
- each side **decrypts the other's static public key** (the `s` tokens),
- `Split()` yields **identical transport keys** on both ends,
- AES-GCM transport messages decrypt **in both directions**.

Verified non-flaky across fresh random keypairs.

## Status & roadmap

This is the transport handshake — one layer of a full WhatsApp client. Still ahead (pure-MFL protocol work): WhatsApp's binary-node (stanza) codec — see [machin-protobuf](https://github.com/javimosch/machin-protobuf) for the protobuf half — the Signal/Double-Ratchet session layer, and device pairing. (Heads-up: unofficial WhatsApp clients can get a number banned.)

## Layout

```
machin-noise/
├── noise.src     # the Noise XX implementation + self-test (MFL)
├── build.sh
└── README.md
```
