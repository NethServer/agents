---
name: "carbon-design"
description: "Use when a designer asks to mock up, prototype or review the design of a page, flow or component of NethServer 8 (NS8), which is built with Carbon: the cluster admin, node and cluster pages, NS8 applications and modules such as CrowdSec, even when NS8 or Carbon is not named; to prepare NS8 screens for developers or bring them into Figma; or to review NS8 labels and UI copy outside a code project, such as in a mockup, a Figma frame or a list of strings. Not for writing, changing or reviewing the code of an NS8 module or of ns8-core, its interface text and translation files included: use nethserver-ns8-module or nethserver-ns8-core, and nebula-frontend for the text. Not for the NS8 User Portal, which uses Nebula, nor for NethSecurity, NethVoice, NethLink, NethService or My Nethesis: use nebula-design."
---

# Carbon Design System (NS8): mockups and prototypes

This skill is used by the product designer to create mockups and prototypes of NethServer 8, share them with developers and bring them into Figma. It is not the developers' implementation skill: developers use `nethserver-ns8-module` (or `nethserver-ns8-core` for the core), in the `nethserver-skills` plugin of this repository, and `nebula-frontend`, in the `frontend-skills` plugin, for the interface text in the code.

The line between them: this skill produces designs (mockups, prototypes, Figma screens, handoff notes) and reviews copy that is not in a code project yet. As soon as the task is to write, change or review code in a project, including its i18n files, it belongs to one of those skills: say so and stop, instead of editing the project.

## Sources of truth

In this order:
1. **ns8-ui-lib** — the `Ns*` components: Storybook https://nethserver.github.io/ns8-ui-lib/ and the repo `NethServer/ns8-ui-lib` (`src/lib-components/<Name>.vue`).
2. **Carbon v10** — the `cv-*` components and the visual style: https://v10.carbondesignsystem.com/ and the Carbon Components Vue Storybook https://nethserver.github.io/carbon-components-vue/.
3. **ns8-core** (`core/ui`) — the existing screens, the page anatomy and the existing strings.
4. **The Figma library "Carbon Design System - Nethesis"** (file key `VNM2VZZ1NgPhbvZ51r3eF2`) — the designs; its color values win over the ones compiled in ns8-core.
5. **For text, the writing guidelines and the glossary of the Nebula Design System**, which apply to NS8 too: `references/writing.md` says how to read them.

The **Carbon Design System** artifact (https://claude.ai/artifact/ApbJTcZUxyza6wcs4vgsdm) and the `references/` files of this skill are working copies of those sources: tokens with Carbon v10 and Figma names, every `Ns*` component with preview and guidelines, NS pictograms and logo. If they disagree with a source of truth, follow the source and say what needs updating in the artifact or the skill.

The Storybooks are built in the browser, so fetching their pages returns nothing. When you need the exact props of a component, clone the repo read-only into a scratch folder (`git clone --depth 1 https://github.com/NethServer/ns8-ui-lib`) and read its source. Mockups rarely need them.

## Scope: Carbon or Nebula?

| Signal | Skill |
|---|---|
| NethServer 8: cluster admin, nodes, NS8 apps/modules, CrowdSec module of NS8; `@nethserver/ns8-ui-lib`, `@carbon/vue`, `carbon-components`, Vue 2; `Ns*`, `cv-*`, `bx--` | **Carbon Design System** (this skill), for designs and copy outside a code project |
| Code in an NS8 project: an `ns8-*` module repository (`imageroot/` + `ui/`) or ns8-core | `nethserver-ns8-module` or `nethserver-ns8-core`; `nebula-frontend` for the interface text |
| NethSecurity, NethVoice admin, NethLink, NethService, My Nethesis, NS8 User Portal; `@nethesis/vue-components`, Vue 3, Tailwind; `Ne*` | Nebula Design System: use the **nebula-design** skill |
| NethVoice CTI (React) | Neither for now: say it is out of scope and ask |

NethSecurity has no Carbon features. If signals contradict each other, stop and ask: never mix `Ns*`/Carbon with `Ne*`/Tailwind. In Claude, use the **Carbon Design System** artifact as the design system of mockups and designs, never the Nebula one and never another design system set as default.

## Reference files

| File | Read when |
|---|---|
| `references/components.md` | Always, for the components you are about to use: when to use, props, rules. |
| `references/patterns.md` | Designing a page or flow; covering states; subscription-gated features; deletions. |
| `references/foundations.md` | Choosing colors, type styles, spacing, radii, shadows, breakpoints. |
| `references/writing.md` | Writing or reviewing any user-facing text; icons, pictograms and logo. |

## Workflow

1. **Plan with components and patterns.** For each part of the screen pick the `Ns*` component (else the `cv-*` one) and the NS8 page anatomy (`patterns.md`). Cover every state: loading, empty, no results, error, disabled/gated, result of the async task, destructive confirmation. Show the important states as separate frames or toggles.
2. **Write real copy** in English following `writing.md`, reusing existing NS8 terms. No placeholder text, realistic sample data (node names, applications, domains).
3. **Build the mockup or prototype.**
   - Frames default to 1920×1080 (taller only when needed to show all content); card grids use 4 columns; layouts stay responsive.
   - Gray `ui-01` page with white `light` tiles; Carbon UI shell (Gray 100 header and side navigation); square corners; no shadows on tiles; Blue NS `interactive-01` as the only brand color; status colors only through the status tokens and always with icon and text.
   - Only components that exist in `ns8-ui-lib` or `@carbon/vue` v2. No dot-ratings (use NsProgressBar), no invented Carbon components.
   - For a mockup to keep and share, make a design from the Carbon Design System artifact; for an interactive prototype, a page built with the same tokens and components (`foundations.md`, `components.md`).
4. **Bring it into Figma when asked.** Use the Figma connector and the Figma skills, building the screen with the components and variables of "Carbon Design System - Nethesis" rather than redrawing them. Figma token names are Carbon v11-style (`$layer-01`); each token note in the artifact, and the token table in `foundations.md`, gives the v10 name used in code.
5. **Self-review** with the checklist below, then hand off.

## Self-review checklist

- [ ] Right system (Scope above): no Ne*/Tailwind in NS8 screens
- [ ] Every state covered: loading, empty, no results, error, disabled/gated, task result
- [ ] One primary button per view or modal; Cancel is secondary; danger only for destructive confirms
- [ ] Row and card secondary actions in an overflow menu; delete last, danger style
- [ ] Gated primary features visible + disabled + info inline notification; gated secondary actions hidden
- [ ] Notification severity matches consequence; errors shown inside the failing card or modal
- [ ] White tiles on the gray page; light inputs on the page, default inputs in cards and modals
- [ ] Copy: Nebula writing guidelines and glossary, sentence case, verb + object buttons, existing NS8 terms reused

## Handoff to developers

Keep it short: what the screen does and which pattern it follows, the components used, the list of new strings, and only the real open points (missing components, assumed data, deviations from existing screens). Developers implement with `nethserver-ns8-module`, the sources of truth and the Figma file.

## Gaps

When a need is not covered, pick the closest existing `Ns*` or `cv-*` component and list it in the handoff. Do not design components that imitate Carbon with custom styles.
