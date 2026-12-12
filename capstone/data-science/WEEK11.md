# Week 11 kickoff — Applied Data Science

## Scope
Harborlight Logistics has a fictional six-agent support desk. The synthetic dataset contains 10,000 incidents spanning 119 days. Analysis uses seed 4031 and documents the simulated patterns in [DATA.md](DATA.md).

## Environment and execution
Ubuntu 26.04.1 ARM64, UTM, k3s and Python virtual environment were used for the December 11 implementation. The core pipeline, validation, reproducibility and basic Kubernetes checks succeeded. The saved checkpoint subsequently booted and ran the analysis successfully.

```bash
source ~/data-science-venv/bin/activate
cd ~/inet4031-labs/capstone/data-science
bash run_pipeline.sh
python3 scripts/validate.py
bash scripts/collect-evidence.sh
```

## Deliverables
- [Control matrix](docs/control-matrix.md): 18 controls.
- [Risk register](docs/risk-register.md): eight risks.
- [Environment checkpoint](docs/environment-checkpoint.md) and [recovery record](docs/checkpoint-restore-test.md).
- [Testing evidence](docs/testing-evidence.md), [tools](docs/tools.md), [staffing report](report.md).

## Remaining scope
Full course application and monitoring recovery, remaining security controls, clean-VM rebuild and presentation verification.
