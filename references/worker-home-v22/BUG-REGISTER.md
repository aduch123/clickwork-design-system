# V22 bug register

| ID | Severity | Reproduction | Correction | Verification |
|---|---|---|---|---|
| QA-01 | Major | Confirm interview attendance, request reschedule or respond to offer; dialog heading ID lost and focus not restored | Route content refresh through existing show() routine to restore heading ID, accessible name and focus | Four failed baseline assertions now pass |
| QA-02 | Major | Confirm attendance, request reschedule, withdraw request; confirmed state is lost | Retain prior attendance state during the request; restore it on withdrawal | Two failed baseline assertions now pass; appointment time unchanged |

Design decision: withdrawing a pending request restores the prior attendance state rather than clearing it. The original appointment remains scheduled throughout. Tests are local prototype checks only.

Harness issue: the initial targeted suite used an incorrect invitation identifier in one assertion. Corrected in the final suite. The splash process timed out after all 17 assertions and its report were written; the runner treats timeouts as non-successful exit status. No additional app defects are claimed from those harness issues.
