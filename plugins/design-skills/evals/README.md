# Evals of the design skills

Test cases for [`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals), which runs
each case with and without the plugin and scores the results. They check that `nebula-design`
and `carbon-design` load for design work on their own products and not for code, and that they
make Claude follow the rules it cannot guess: the UX team's pending decisions, the glossary, the
icon dictionary, NethSecurity's staged changes, the NethServer 8 brand color and surfaces.

| Case | What it checks |
| --- | --- |
| `trigger-design-mockup` | The skill loads for an HTML prototype with no code project, and the prototype follows the team rules: drawer `Create`, action-led delete modal, empty state with the only Primary, emerald NethVoice shell |
| `trigger-design-copy` | The skill loads for a review of mockup texts outside a project, and finds their mistakes |
| `trigger-italian` | The same kind of review, asked in Italian, loads the skill |
| `copy-pending-decisions` | Pending decision: `Qualcosa è andato storto.`; also rules now on the site: statuses as icon + label rather than badges, the drawer `Create` without the object |
| `copy-glossary` | Glossary terms only, checked with exact regexes: `Threat Shield`, `MultiWAN`, `Sign in`, `unit` for a NethSecurity installation and its Italian `unità` |
| `copy-nethsecurity-toast` | No success toast for a NethSecurity change that is only staged |
| `icon-missing-meaning` | For a meaning missing from the icon dictionary, the designer is asked, with custom and Font Awesome candidates |
| `no-trigger-code` | The skill does not load for a dark theme fix in a Vue component, which belongs to `nebula-frontend` |
| `no-trigger-ns8` | The skill does not load for a NethServer 8 mockup, which belongs to `carbon-design` |
| `carbon-trigger-mockup` | `carbon-design`, and not `nebula-design`, loads for a NethServer 8 HTML prototype with no code project, and the prototype follows the NS8 rules: Blue NS `#00a2de`, white square tiles on the gray page, delete confirmed by typing the name, `backup destination` |
| `carbon-trigger-copy` | `carbon-design`, and not `nebula-design`, loads for a review of NethServer 8 mockup texts outside a project, and fixes them with the glossary terms that apply to NS8: `Uninstall`, `Clone`, `Move`, `Hostname`, `Backup destination` |
| `carbon-no-trigger-nethsecurity` | `carbon-design` does not load for a NethSecurity mockup, which belongs to `nebula-design` |
| `carbon-no-trigger-code` | Neither design skill loads for a change to the Vue 2 interface of an NS8 module, which belongs to `nethserver-ns8-module` and `nebula-frontend` |

The cases whose names start with `carbon-` are for `carbon-design`; the others for
`nebula-design`. Both skills are in this plugin, so the suite checks the line between them: the
`carbon-*` cases check that the other design skill does not load, or loads when it should.

The suite loads only this plugin, so it cannot check which skill wins when the other plugins are
installed too: their descriptions draw the line. Code in a frontend project goes to
`nebula-frontend`, code of an NS8 module to `nethserver-ns8-module` (with `nebula-frontend` for its
interface text), designs and copy outside a project to `nebula-design` or, for NethServer 8,
`carbon-design`. `carbon-no-trigger-code` only checks that the design skills stay out of it.

## Run

Same requirements as the [frontend evals](../../frontend-skills/evals/README.md#run). From
`plugins/design-skills`:

```bash
claude plugin eval . --scaffold --trust-plugin --no-publish \
  --allow-tools Bash Edit Write \
  "WebFetch(domain:nethesis.github.io)" "WebFetch(domain:raw.githubusercontent.com)"
```

To try one change, run a single case once: `--case trigger-design-copy --runs 1`, or
`--case carbon-trigger-copy --runs 1` for `carbon-design`.

A case that scores the same with and without the plugin (Δ 0) does not test the skill: make it
depend on a rule Claude cannot guess, as the `copy-*` and `icon-*` cases do.
