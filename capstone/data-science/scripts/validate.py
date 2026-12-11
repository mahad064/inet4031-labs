#!/usr/bin/env python3
import csv
from datetime import datetime
from pathlib import Path
p = Path(__file__).resolve().parent.parent / "output/tickets.csv"
with p.open(newline="", encoding="utf-8") as f:
    rows = list(csv.DictReader(f))
def check(condition, label):
    if not condition:
        raise ValueError(label)
    print("PASS:", label)
check(len(rows) >= 10000, "minimum row count")
check(len({r["id"] for r in rows}) == len(rows), "unique IDs")
required = ("id","title","description","category","status","created_at")
check(all(all(r[k].strip() for k in required) for r in rows), "required fields")
categories = {"Scanners and handhelds","Dispatch application","Printers and labels","Logins and access","Network"}
check(all(r["category"] in categories and r["status"] in {"closed","open","in_progress"} for r in rows), "allowed values")
times = [datetime.fromisoformat(r["created_at"]) for r in rows]
check((max(times)-min(times)).days >= 90, "date coverage")
for r in rows:
    if r["status"] == "closed":
        hours = float(r["resolution_hours"])
        delta = (datetime.fromisoformat(r["resolved_at"])-datetime.fromisoformat(r["created_at"])).total_seconds()/3600
        if hours <= 0 or abs(delta-hours) > 0.001:
            raise ValueError("Invalid resolution for ticket "+r["id"])
    elif r["resolved_at"] or r["resolution_hours"]:
        raise ValueError("Unexpected resolution for ticket "+r["id"])
print("PASS: resolution consistency")
