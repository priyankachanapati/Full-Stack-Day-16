#!/bin/bash
# Targeted refactor tests: triage unit tests, golden characterization, LLM mocking, AI routes.
cd "$(dirname "$0")/../../01-Code/backend"
uv run -q pytest -q -p no:warnings tests/test_ai_triage.py tests/test_triage_characterization.py tests/test_llm_mocking.py tests/test_ai_routes.py 2>&1 | tail -1
