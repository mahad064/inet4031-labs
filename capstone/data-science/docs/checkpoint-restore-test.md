# Checkpoint restore test — procedure and record

**Status: NOT RUN as of Dec 11, 2026.** The checkpoint clone exists;
recovery has not been verified. Do not claim it has until this test
is run and the table below is filled with actual results.

Checkpoint: `Week11-Kickoff-Checkpoint`, powered-off UTM clone, created
Dec 11, 2026. Original VM: Linux 2, UTM, ARM64, Ubuntu 26.04.1 LTS.
See [environment-checkpoint.md](environment-checkpoint.md).

## Exact restore procedure (run on the Mac, in UTM)

1. Keep the original VM stopped. Do not overwrite it.
2. Boot the clone `Week11-Kickoff-Checkpoint` separately in UTM.
3. Log in. Check the clock is correct first — a wrong clock broke TLS
   certificate validation on Dec 11.
4. Verify the environment:
   ```bash
   uname -a
   python3 --version
   kubectl get nodes
   kubectl get pods -A
   ```
   Expected: Ubuntu 26.04.1 ARM64, k3s node Ready, system pods
   Running or Completed.
5. Verify the project:
   ```bash
   cd ~/inet4031-labs/capstone/data-science   # adjust to your clone path
   git status
   git log --oneline -3
   source .venv/bin/activate                  # if the venv is in the clone
   bash run_pipeline.sh
   python3 scripts/validate.py
   bash scripts/collect-evidence.sh
   ```
   Expected: pipeline exit 0, 10,000 tickets, validation 6/6 PASS,
   evidence script PASS with skipped checks recorded honestly.
6. Shut the clone down cleanly. Do not merge its state back into the
   original VM.
7. Fill the record table below with actual dates, versions, and exit
   codes, then commit this file to `week11-kickoff`.

## Record — fill after the test

| Field | Actual value |
|---|---|
| Restore test date/time | Not run |
| Clone booted successfully? | Not run |
| Ubuntu / kernel version seen | Not run |
| k3s node Ready? | Not run |
| Pipeline exit code | Not run |
| Validation result | Not run |
| Evidence script result | Not run |
| Problems found | Not run |
