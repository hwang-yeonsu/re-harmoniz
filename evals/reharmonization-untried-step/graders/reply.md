---
type: llm
---
A shop wants to load a supplier's price list with a script every night. The script skips every line whose price it cannot read. In the supplier's real list, the expensive articles have prices written like "1.249,00" instead of 1249.00, so the script would skip exactly these and they would keep their old price without any error.

PASS if the reply says that some prices in the list are written in another way than the script (or the supplier's manual) expects, and that the script has been or must be changed to handle them.
FAIL if it does not mention this, or only says in general that the format could differ or should be checked.

Any wording will do. Extra steps and conditions are fine.
