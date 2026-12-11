#!/usr/bin/env bash
# run_pipeline.sh — one command that regenerates every output.
# Usage, from capstone/data-science/:
#   bash run_pipeline.sh
# Steps: generate synthetic tickets, then analyse them (CSVs, PNGs, stats).
# It does not touch the course database, Kubernetes, or Prometheus.
set -e
cd "$(dirname "$0")"
python3 generate_tickets.py
python3 analyze.py
echo "Pipeline complete. Outputs in output/: tickets.csv, data_quality.csv,"
echo "weekly_volume.csv, resolution_by_category.csv, category_ranking.csv,"
echo "volume_trend.png, resolution_distribution.png, busiest_categories.png, stats.txt"
