---
description: Evaluate a design and counterexamples in up to two rounds
agent: pair
---
Discuss the design only. Do not edit source code. First confirm the user's goals and the interfaces that must remain compatible. Give architect the goals, constraints, and relevant paths. Wait for the proposal, then pass the concrete design and original constraints to reviewer without revealing the author's preferences. Ask reviewer to identify inputs, concurrent execution orderings, or target platforms that could invalidate the design. If there is a substantive disagreement, send only the strongest counterexample back to the original architect session once. Limit the discussion to two rounds. Finish with a recommendation, any invariants that remain unverified, and one unresolved trade-off. Do not implement the design automatically.
Design task:
$ARGUMENTS
