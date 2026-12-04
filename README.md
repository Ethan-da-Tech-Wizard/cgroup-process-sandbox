![cgroup-process-sandbox](assets/hero-banner.svg)

# Cgroup Process Sandbox

[![CI](https://github.com/Ethan-da-Tech-Wizard/cgroup-process-sandbox/actions/workflows/ci.yml/badge.svg)](https://github.com/Ethan-da-Tech-Wizard/cgroup-process-sandbox/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
![Platform](https://img.shields.io/badge/Platform-Linux_%7C_cgroup_v2_%2B_unshare-informational)
![Dependencies](https://img.shields.io/badge/Dependencies-Zero_Dependencies_%7C_Bash_%2B_Stdlib-brightgreen)

A lightweight Linux shell wrapper for running commands inside rootless namespace isolation (`unshare`) and `cgroup v2` resource caps (`systemd-run`), keeping runaway workloads from locking up your machine.

## Why Use This? (Plain English)

- **Stops freezes before they happen:** Keeps runaway builds, test suites, scripts, or AI agents from eating all your RAM and locking up your Linux desktop.
- **No Docker or root daemon required:** Runs with zero external dependencies using built-in Linux kernel features (`cgroup v2`, `unshare`, and `systemd-run`).
- **Safe by default:** Caps RAM (with swap disabled to prevent disk thrashing) and CPU while isolating PIDs and network namespaces so misbehaving child processes are cleanly reaped and cannot signal your desktop session.

## 30-Second Quickstart

```sh
# Run any command with default cgroup v2 caps (3G RAM, 0 swap, 400% CPU) and namespace isolation
bash scripts/ethan_capped_run.sh python3 -c "print('sandboxed')"

# Override the memory cap for a heavier build or test run
ETHAN_CAP=1G bash scripts/ethan_capped_run.sh make -j4

# Or use the convenience launcher (runs commands or the test suite)
./launch.sh python3 -c "print('sandboxed')"
./launch.sh --test
```

## Live Execution Proof (Real Run)

Real Linux `cgroup v2` + `unshare` execution showing PID namespace isolation (`PID 3`, ephemeral `HOME`), hard OOM containment (`ETHAN_CAP=64M` killing a 200 MB allocation with exit code `137`), and the full `14/14` unit test suite passing:

![Real live terminal run of cgroup-process-sandbox](assets/live-run-screenshot.png)

## How it works

- By default, the wrapper checks whether user, PID and network namespaces are available; it refuses that mode if the check fails.
- When a systemd user bus is available, the wrapper invokes `systemd-run` with a memory limit, swap limit and CPU quota. `ETHAN_CAP` changes the default memory limit.
- The wrapper includes a GPU-temperature wait and file-lock based concurrency slots. Temperature checks are best effort and can fail open.
- `ETHAN_HOST=1` skips namespace isolation. If the systemd user bus is unavailable, the command runs without the systemd cgroup limits.

## Before running

Read [the wrapper](scripts/ethan_capped_run.sh) and [the test file](scripts/test_ethan_capped_run.py), and check the requirements on the target Linux host. The repository also contains a host-configuration script; inspect its effects before using it.

```sh
bash scripts/ethan_capped_run.sh <command> [arguments...]
```

Platform support: Linux only (macOS is not yet supported).

## Limitations

Namespace and cgroup behavior depend on host configuration and permissions. This wrapper does not guarantee host stability, complete isolation, or protection against every untrusted workload. Confirm which controls actually took effect for each run.

## Tests & Visual Diagnostics

```sh
python3 -B -m unittest -v scripts/test_ethan_capped_run.py
```

The test suite validates cgroup memory limits, namespace PID 1 process reaping, signal containment, and graceful degradation across unprivileged environments. Continuous integration executes on Ubuntu runners (`.github/workflows/ci.yml`).

### Visual Diagnostics Walkthrough

<p align="center">
  <img src="docs/assets/cgroup_process_execution.svg" alt="Cgroup Process Execution" width="860">
</p>

<p align="center">
  <img src="docs/assets/cgroup_enforcement_telemetry.svg" alt="Cgroup Memory Cap Breach & Containment" width="860">
</p>

## Engineering Standards & Magi Bible

All scripts, resource governance wrappers, and documentation follow the **[Magi Bible: Engineering Foundations & Safety Standards for AI Coding](MAGI_BIBLE.md)** and **[MAGI_LOOK_HERE.md](MAGI_LOOK_HERE.md)**:
- **[MAGI_LOOK_HERE.md](MAGI_LOOK_HERE.md)**: Universal contributor & AI agent onboarding guide, visual walkthrough requirements, zero-PII validation rules.
- **[MAGI_BIBLE.md](MAGI_BIBLE.md)**: Core engineering foundations, multi-seat governance, and verification checklists.
- **Rule 16 Commenting Invariant:** Code contains comprehensive structural headers and inline rationale.
- **Fail-Closed Security:** Refuses unisolated execution by default if kernel namespaces fail; requires explicit opt-in for host mode.
- **Zero Secrets & Leak-Scrubbed:** Free of private tokens, paths, or personal hostnames.
- **Visual Diagnostics:** Clear terminal walkthrough cards documenting operational behavior.
