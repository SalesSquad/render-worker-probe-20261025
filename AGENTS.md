# Encrypted Blender render worker (finished)

**This repository is public.** It began as a probe of GitHub-hosted runners and became the worker that rendered the Lieri
pet character: encrypted input, encrypted output. That work is finished: the pull request that integrated the renderer (#1)
records a successful final run and delivery packages, and only agent metadata has changed since. Keep it as the reference
for the technique.

Never commit a decrypted payload, a render, a Blender file or the key. The key is not in Git; it stayed in the ignored local
file `.lieri-payload-key` on the machine that made the run, so `lieri-payload.tar.gz.enc` cannot be opened from a clone.

## Check

```sh
bash .dot/check.sh
```

From the root. It verifies that the payload is still ciphertext, that no tracked file is named like an image,
model, video, sound, archive, page or key, and that every workflow shell block parses. Nothing is decrypted or rendered. Both workflows are started by hand; nothing runs on merge.

## Where things are

- `.github/workflows/render-encrypted.yml`: stages `neutral`, `full`, `ids`, `repair`, `export`; needs the secret
  `LIERI_PAYLOAD_KEY`. Result artifacts were kept for 3 days.
- `.github/workflows/probe.yml`: the original two-minute runner probe.

<!-- agent-layout:entry:v1 -->
Read the [project agent guide](docs/agent/README.md) for ownership, implementation paths, checks and research handoff.
<!-- agent-layout:entry:end sha256=60ce9be3bafb1a943322cf7408e80073d1a46ad240d13fa86437f6a760d408c3 -->
