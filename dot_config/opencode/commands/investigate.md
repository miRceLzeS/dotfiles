---
description: Investigate two leads in parallel without changing code
agent: pair
---
Conduct a read-only investigation of the issue below. If no issue is provided, first ask the user to describe the symptom. Make clear that this command authorizes two local subtasks for this round.
Give scout a self-contained description of the entry point, symptoms, and constraints. Ask scout to reconstruct the call chain. In parallel, give reviewer the same facts and ask for an independent search for counterexamples or alternative explanations without hinting at the expected conclusion. Neither subagent may edit code. If needed, follow up once in the original session. Wait for both reports, then check the evidence against the current source. Do not search the web without the user's explicit consent.
Report the most likely cause, evidence against it, file locations, and the next minimal verification command. Clearly distinguish checks that have not been run from actual results.
Issue:
$ARGUMENTS
