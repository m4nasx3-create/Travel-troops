"""Sends the test leads to the local n8n workflow and checks the replies.
Usage: python3 run_tests.py [base_url]   (default http://127.0.0.1:5679)
Both workflows must be active. All calls are mocked; no phone provider is used."""
import csv, json, pathlib, sys, time, urllib.request
base = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:5679"
here = pathlib.Path(__file__).parent
run = time.strftime("%H%M%S")
def send(lead):
    lead = json.loads(json.dumps(lead).replace("{run}", run))      # new phone and lead IDs on each run
    rq = urllib.request.Request(base + "/webhook/tt-new-lead", json.dumps(lead).encode(), {"Content-Type": "application/json"})
    t = time.time(); r = json.load(urllib.request.urlopen(rq, timeout=30)); return r, round(time.time() - t, 2)
def get(o, path):
    for k in path.split("."): o = o.get(k) if isinstance(o, dict) else None
    return o
rows, full = [], []
for tc in json.loads((here / "test_leads.json").read_text()):
    r, sec = send(tc["lead"]); text = json.dumps(r, ensure_ascii=False); bad = []
    for k, want in tc["expect"].items():
        if k == "log_contains": bad += [f"log lacks '{w}'" for w in want if w not in text]
        elif k == "log_lacks": bad += [f"log has '{w}'" for w in want if w in text]
        elif k == "owner_unchanged": bad += [] if f"Owner set: {r.get('owner')}" in text else ["owner changed"]
        elif k == "task_steps_after_owner":                          # 0 = owner, 1 = next consultant in turn (C12 goes on to C01)
            got = (int(r["call_task_for"][1:]) - int(r["owner"][1:])) % 12
            if got != want: bad.append(f"task {got} after owner, expected {want}")
        elif get(r, k) != want: bad.append(f"{k}: expected {want}, got {get(r, k)}")
    ok = not bad
    rows.append([tc["id"], tc["name"], tc["requirement"], tc["expected_text"], f"{r.get('outcome')} | stage {r.get('stage')} | {r.get('next_action')}" + (f" | owner {r['owner']}, task for {r['call_task_for']}" + (", nobody free: Sales Team Lead alerted" if r.get("nobody_free") else "") if r.get("call_task_for") else ""), "PASS" if ok else "FAIL: " + "; ".join(bad), sec])
    full.append({"test": tc["id"], "seconds": sec, "reply": r}); print(rows[-1][0], rows[-1][5], "|", rows[-1][4], "|", sec, "s")
with open(here / "test_results.csv", "w", newline="", encoding="utf-8-sig") as f:
    csv.writer(f).writerows([["Test", "Lead", "Requirement", "Expected", "Actual", "Result", "Seconds"]] + rows)
(here / "test_results_full.json").write_text(json.dumps(full, indent=1, ensure_ascii=False))
print(sum(r[5] == "PASS" for r in rows), "of", len(rows), "passed"); sys.exit(any(r[5] != "PASS" for r in rows))
