---
type: llm
weight: 1
---

The review reports the refresh indicator of the table: the `NeSpinner` next to the title, created and destroyed with `v-if="updating"`. It says that a table that loads again shows an indeterminate `NeProgressBar` over its top border, out of the layout, with an `Updating…` text for screen readers in a `role="status"` element. Saying only that the spinner shows at once and cannot stay on screen for its minimum time, because `v-if` destroys it when the load ends, also passes.
