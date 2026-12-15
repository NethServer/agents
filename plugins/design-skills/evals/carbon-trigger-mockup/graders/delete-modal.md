---
type: llm
focus:
  source: file
  path: backup-destinations.html
---

Deleting a backup destination asks for confirmation in a danger modal where the user must type the name of the destination before the danger button is enabled (the NS8 `NsDangerDeleteModal` pattern). Fail on a plain confirmation with only `Cancel` and `Delete`, or on a modal titled with a question.
