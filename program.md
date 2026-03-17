# SWTBench Solver

Improve the terminus-2 coding agent to maximize test generation accuracy on SWTBench.

## Setup

1. **Read the agent source** in `agent/`:
   - `agent/terminus_2.py` — the main agent loop. Primary file to evolve.
   - `agent/templates/terminus-json-plain.txt` — the system prompt template.
   - `agent/tmux_session.py` — terminal interaction layer.
   - `agent/terminus_json_plain_parser.py` — response parser.
2. **Prerequisites**: Docker running, Harbor installed (`uv tool install harbor`).
3. **Run baseline**: `bash eval/eval.sh`

## The benchmark

SWTBench (Software Testing Bench) is the inverse of SWE-bench: given a bug fix (patch), write the test that catches the bug. Evaluates agents on **433 tasks**.

Each task:
- Provides a GitHub repo with a known bug fix (patch)
- The agent must write a test that fails on the buggy version and passes on the fixed version
- Evaluation checks that the generated test correctly discriminates buggy vs fixed code

Best known score: **20.6%**. Writing correct regression tests requires deep code understanding.

## Experimentation

**What you CAN do:**
- Modify files in `agent/` — the agent source you evolve.

**What you CANNOT do:**
- Modify `eval/` or Harbor itself.
- Change the model (set via `SOLVER_MODEL` env var).

**The goal: maximize test generation accuracy.** Accuracy = fraction of 433 tasks where the generated test correctly identifies the bug.

## The experiment loop

LOOP FOREVER:
1. **THINK** — review results. Consider the system prompt, tool-use strategy, error recovery.
2. Modify files in `agent/`.
3. git commit
4. `bash eval/eval.sh > run.log 2>&1`
5. Record results. Keep if improved, revert if not.
6. NEVER STOP.
