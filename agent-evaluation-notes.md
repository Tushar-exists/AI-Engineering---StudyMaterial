# Agent evaluation: quick notes

- **Outcome vs trajectory:** score the final answer and the steps separately. A right answer can hide wrong or wasted tool calls.
- **Tool-call checks:** right tool, valid arguments, sensible order, recovery after an error.
- **Repeat runs:** agents are non-deterministic, so report a pass rate over several runs, not one result.
- **LLM as judge:** use a clear rubric, and check the judge against human labels before trusting it.
- **Regression set:** turn each real failure into a test case.
- **Track cost and latency** next to quality.
