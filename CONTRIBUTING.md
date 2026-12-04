# Contributing to Cgroup Process Sandbox

Contributions, bug reports, and documentation improvements are welcome! All contributions are accepted under the repository's [Apache License 2.0](LICENSE).

## Engineering Standards

Before opening a pull request, please review:

- [MAGI_LOOK_HERE.md](MAGI_LOOK_HERE.md) — contributor onboarding, visual walkthrough standards, and zero-PII hygiene rules.
- [MAGI_BIBLE.md](MAGI_BIBLE.md) — core engineering foundations and verification checklists.

Key invariants to preserve:

- **Zero external dependencies:** Scripts must rely only on standard Linux utilities (`bash`, `unshare`, `systemd-run`, `flock`) and the Python standard library for tests.
- **Fail-closed defaults:** Never silently fall back from namespace isolation to host execution without explicit opt-in (`ETHAN_HOST=1`).
- **No secrets or PII:** Never commit tokens, private hostnames, local absolute paths, or personal data.

## Local Verification

Run syntax checks and the full test suite before submitting a PR:

```sh
bash -n scripts/ethan_capped_run.sh scripts/ethan_memory_safety_setup.sh launch.sh
python3 -B -m unittest discover -s scripts -p "test_*.py" -v
```

You can also run the test suite via the launcher:

```sh
./launch.sh --test
```

## Pull Request Workflow

1. Fork the repository and create a focused branch from `main`.
2. Keep changes minimal, well-commented, and covered by unit tests where applicable.
3. Verify that all syntax checks and unit tests pass locally (matching `.github/workflows/ci.yml`).
4. Open a pull request describing what changed, why, and how it was verified.
