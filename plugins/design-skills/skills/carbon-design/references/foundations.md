# NS8 foundations

Working copy of the tokens of the Carbon Design System artifact (tokens.json); sources of truth are ns8-ui-lib, ns8-core and the Figma library "Carbon Design System - Nethesis". Token names are Carbon v10 (`$ui-01`, `$interactive-01`…), as in code.

## Tokens

- Name tokens with Carbon v10 names (`ui-01`, `interactive-01`, `text-02`, `support-04`…), the names used in `ns8-ui-lib` SCSS. Each token's usage note gives the Figma (Carbon v11-style) name used in the library, for example `ui-01` = `$layer-01`.
- Color values follow the Figma library. Where `ns8-core` compiles a different value, the value in the table below wins and the code is to be aligned: `support-04` and `link-02` (#0090de in code), `active-primary` and `active-tertiary` (#0085b7 in code), `hover-primary-text` (#0090de in code), `hover-primary` and `hover-tertiary` (#0094ca in code), `hover-ui` (#e5e5e5 in code, the Carbon v10 default; #e8e8e8 is the Gray 10 hover of Figma).
- One light theme only. NS8 has no dark mode; the header and side navigation use the Carbon UI shell (Gray 100).

## Color

- Blue NS `interactive-01` (#00a2de) is the only brand color: primary buttons, links (`link-01`), focus (`focus`), selected elements (`interactive-04`). Hover is `hover-primary` (#0081b0).
- Page ground is `ui-01` (#f4f4f4, set on the body by ns8-core). Cards and tiles are white `ui-02` (cv-tile `light`). Inputs placed directly on the page are light (`field-02`); inside cards and modals they use `field-01`.
- Text: `text-01` for content and headings, `text-02` for labels and descriptions, `text-05` for helper text, `text-03` only for placeholders.
- Status: error `support-01` / `danger-01`, success `support-02`, warning notifications `support-03`, info `support-04`. In pages, warning text and icons use `ns-warning` (#ff832b); warning status icons and the progress bar warning threshold use `ns-warning-status` (#eb991e); disabled status icons use `ns-disabled` (#767676).
- Always pair a status color with an icon and a word.
- Focus is a 2px `focus` ring in Blue NS everywhere, Effects borders included (the Carbon Blue 60 #0f62fe of the original kit is not used).

## Typography

- IBM Plex Sans for UI, IBM Plex Mono for code (`code-01`, `code-02`).
- Page title: `productive-heading-04` (28/36), 2rem above and 1.5rem below (`.page-title`); the description under it is `text-02`, 0.5rem below (`.title-description`).
- Card and modal titles: `productive-heading-03` (20/28). Notification titles and table headers: `productive-heading-01` (14/18, 600).
- Body text: `body-short-01` (14/18) in tables and controls, `body-long-01` (14/20) for paragraphs. Labels and helper text: `label-01` / `helper-text-01` (12/16).

## Layout and shape

- Carbon 16-column grid. Spacing uses the Carbon scale `spacing-01` … `spacing-13` (2px to 160px).
- Tiles stack with `spacing-07` (2rem) between them, `spacing-05` (1rem) below 671px (`breakpoint-medium`). Inline notifications also take a 2rem bottom margin.
- Form fields are capped at 38rem wide above `breakpoint-medium`.
- Everything is square (`radius-none`). Only tags are pills (`radius-tag`), tooltips take `radius-tooltip`.
- No shadows on tiles. `shadow-menu` only on overflow menus, dropdown lists, tooltips and toast notifications.


## Color tokens

| Token | Value | Use |
|---|---|---|
| `ui-background` | #ffffff | Carbon page background token. NS8 does not use it as page ground: ns8-core sets the body to `ui-01`. Figma: $background. |
| `ui-01` | #f4f4f4 | Page ground of the NS8 UI (body background, set by ns8-core); default `field-01` fill. Figma: $layer-01. |
| `ui-02` | #ffffff | Cards and tiles (cv-tile `light`), data tables, modal surface: white on the `ui-01` page. Figma: $layer-02. |
| `ui-03` | #e0e0e0 | Subtle borders and dividers, table header fill. Figma: $border-subtle-00, $layer-accent-01. |
| `ui-04` | #8d8d8d | Bottom border of fields, toggle off track. Figma: $border-strong-01, $toggle-off. |
| `ui-05` | #161616 | Highest-contrast border. Figma: $border-inverse. |
| `interactive-01` | #00a2de | Primary button fill (Blue NS). Figma: $button-primary. |
| `interactive-02` | #393939 | Secondary button fill. Figma: $button-secondary. |
| `interactive-03` | #00a2de | Tertiary button border and text. Figma: $button-tertiary. |
| `interactive-04` | #00a2de | Selected and active elements: checkbox, toggle on, tabs underline, selected tile border, interactive icons. Figma: $interactive, $border-interactive, $icon-interactive. |
| `text-01` | #161616 | Primary text and headings on `ui-background`, `ui-01`, `ui-02`. Figma: $text-primary. |
| `text-02` | #525252 | Secondary text, field labels, `.title-description`. Figma: $text-secondary. |
| `text-03` | #a8a8a8 | Placeholder text. Figma: $text-placeholder. |
| `text-04` | #ffffff | Text on `interactive-01`, `interactive-02`, `danger-01`. Figma: $text-on-color. |
| `text-05` | #6f6f6f | Helper text under fields. Figma: $text-helper. |
| `text-error` | #da1e28 | Field error messages. Figma: $text-error. |
| `icon-01` | #161616 | Primary icons. Figma: $icon-primary. |
| `icon-02` | #525252 | Secondary icons, overflow menu trigger. Figma: $icon-secondary. |
| `icon-03` | #ffffff | Icons on interactive fills and on `inverse-02`. Figma: $icon-on-color, $icon-inverse. |
| `link-01` | #00a2de | Links and ghost button text. Figma: $link-primary. |
| `link-02` | #00a2de | Secondary links (ns8-core compiles #0090de). Figma: $link-secondary. |
| `inverse-link` | #7cdcff | Links on `inverse-02`. Figma: $link-inverse. |
| `visited-link` | #8a3ffc | Visited links. Figma: $link-visited. |
| `field-01` | #f4f4f4 | Input fill inside white `ui-02` cards and modals. Figma: $field-01. |
| `field-02` | #ffffff | Light input fill, used directly on the gray `ui-01` page. Figma: $field-02. |
| `inverse-01` | #ffffff | Text on `inverse-02`. Figma: $text-inverse. |
| `inverse-02` | #393939 | High-contrast surface: tooltips. Figma: $background-inverse. |
| `support-01` | #da1e28 | Error status: icons, notification accent, invalid border. Figma: $support-error. |
| `support-02` | #198038 | Success status: `.ns-success`, healthy progress bar. Figma: $support-success. |
| `support-03` | #f1c21b | Warning notification icon and accent. Figma: $support-warning. |
| `support-04` | #00a2de | Information notification, `.ns-info` (ns8-core compiles #0090de). Figma: $support-info. |
| `inverse-support-01` | #fa4d56 | Error on dark surfaces. Figma: $support-error-inverse. |
| `inverse-support-02` | #42be65 | Success on dark surfaces. Figma: $support-success-inverse. |
| `inverse-support-03` | #f1c21b | Warning on dark surfaces. Figma: $support-warning-inverse. |
| `inverse-support-04` | #55d1ff | Info on dark surfaces. Figma: $support-info-inverse. |
| `overlay-01` | rgba(22, 22, 22, 0.5) | Modal backdrop. Figma: $overlay. |
| `danger-01` | #da1e28 | Danger button fill, `.ns-error`. Figma: $button-danger-primary. |
| `danger-02` | #da1e28 | Danger tertiary and ghost text. Figma: $button-danger-secondary. |
| `focus` | #00a2de | Focus ring, 2px, on every focusable element (Blue NS, also for the Effects borders). |
| `inverse-focus-ui` | #ffffff | Focus on `inverse-02`. Figma: $focus-inverse. |
| `hover-primary` | #0081b0 | Hover on `interactive-01` (ns8-core compiles #0094ca). Figma: $button-primary-hover. |
| `active-primary` | #0072a3 | Active on `interactive-01` (ns8-core compiles #0085b7). Figma: $button-primary-active. |
| `hover-primary-text` | #0081b0 | Hover on `link-01` (ns8-core compiles #0090de). Figma: $link-primary-hover. |
| `hover-secondary` | #4c4c4c | Hover on `interactive-02`. Figma: $button-secondary-hover. |
| `active-secondary` | #6f6f6f | Active on `interactive-02`. Figma: $button-secondary-active. |
| `hover-tertiary` | #0081b0 | Hover on `interactive-03` (ns8-core compiles #0094ca). Figma: $button-tertiary-hover. |
| `active-tertiary` | #0072a3 | Active on `interactive-03` (ns8-core compiles #0085b7). Figma: $button-tertiary-active. |
| `hover-ui` | #e8e8e8 | Hover on `ui-01`, `field-01`, ghost buttons (ns8-core compiles #e5e5e5). Figma: $layer-hover-01 (Gray 10 hover). |
| `hover-light-ui` | #e8e8e8 | Hover on `ui-02`, `field-02`. Figma: $layer-hover-02. |
| `hover-row` | #e8e8e8 | Table row hover. |
| `hover-selected-ui` | #cacaca | Hover on selected rows and items. Figma: $layer-selected-hover-01. |
| `active-ui` | #c6c6c6 | Active on `ui-01`. Figma: $layer-active-01. |
| `active-light-ui` | #c6c6c6 | Active on `ui-02`. Figma: $layer-active-02. |
| `selected-ui` | #e0e0e0 | Selected on `ui-01` (selected row). Figma: $layer-selected-01. |
| `selected-light-ui` | #e0e0e0 | Selected on `ui-02`. Figma: $layer-selected-02. |
| `inverse-hover-ui` | #4c4c4c | Hover on `inverse-02`. Figma: $background-inverse-hover. |
| `hover-danger` | #ba1b23 | Hover on danger buttons. Figma: $button-danger-hover. |
| `active-danger` | #750e13 | Active on danger buttons. Figma: $button-danger-active. |
| `disabled-01` | #f4f4f4 | Disabled field and tile fill (Carbon v10; no Figma entry). |
| `disabled-02` | #c6c6c6 | Disabled button fill and disabled borders. Figma: $button-disabled, $border-disabled. |
| `disabled-03` | #8d8d8d | Disabled text on color. Figma: $text-on-color-disabled. |
| `highlight` | #caf1ff | Highlighted text and rows. Figma: $highlight. |
| `decorative-01` | #e0e0e0 | Decorative dividers. |
| `button-separator` | #e0e0e0 | Separator between fluid buttons in the modal footer. Figma: $button-separator. |
| `skeleton-01` | #e5e5e5 | Skeleton fill for graphics. Figma: $skeleton-background. |
| `skeleton-02` | #c6c6c6 | Skeleton fill for text lines. Figma: $skeleton-element. |
| `ns-warning` | #ff832b | NS8 `.ns-warning`: warning text and icons in pages. Figma: $support-caution-major. |
| `ns-warning-status` | #eb991e | NS8 warning status: status icons (NsStatusCard) and the NsProgressBar warning threshold. From ns8-ui-lib $ns-warning-status-color. |
| `ns-disabled` | #767676 | NS8 `.ns-disabled`: disabled status icons and text. From ns8-core. |
| `ns-border-strong` | #393939 | NS addition in Figma ($border-strong-ns), Gray 80 strong border. |

Tag colors: `tag-background-*`, `tag-color-*`, `tag-hover-*` for blue, cyan, green, magenta, purple, red, teal, gray, cool-gray, warm-gray (Carbon v10 palette). In code just set NsTag `kind`.

## Type styles

| Style | Size / line height | Weight | Use |
|---|---|---|---|
| `body-short-01` | 14px / 18px | 400 | Default UI text: table cells, notification text, descriptions. |
| `body-long-01` | 14px / 20px | 400 | Multi-line paragraphs in cards and modals. |
| `body-short-02` | 16px / 22px | 400 | Larger single-line text. |
| `body-long-02` | 16px / 24px | 400 | Larger paragraphs. |
| `label-01` | 12px / 16px | 400 | Field labels, tags, table column metadata. |
| `helper-text-01` | 12px / 16px | 400 | Helper and error text under fields. |
| `productive-heading-01` | 14px / 18px | 600 | Notification titles, table headers, small section titles. |
| `productive-heading-02` | 16px / 22px | 600 | Card and tile titles (h4/h5). |
| `productive-heading-03` | 20px / 28px | 400 | Modal titles, card titles h3, page subtitles. |
| `productive-heading-04` | 28px / 36px | 400 | Page title (h2 .page-title). |
| `productive-heading-05` | 32px / 40px | 400 | Large display numbers (status card value). |
| `productive-heading-06` | 42px / 50px | 300 | Display, login and welcome screens. |
| `productive-heading-07` | 54px / 64px | 300 | Largest display. |
| `code-01` | 12px / 16px | 400 | Inline code, IDs, hashes. |
| `code-02` | 14px / 20px | 400 | Code snippets (NsCodeSnippet), log lines. |

## Spacing

- `spacing-01` 2px: Hairline offsets.
- `spacing-02` 4px: Icon to label, tight gaps.
- `spacing-03` 8px: Gap between related items; .title-description top margin.
- `spacing-04` 12px: Small paddings.
- `spacing-05` 16px: Tile padding; .page-subtitle and .toolbar bottom margin; tile bottom margin on small screens.
- `spacing-06` 24px: Bottom margin of .page-title; tabs bottom margin.
- `spacing-07` 32px: Top margin of .page-title; space between tiles and inline notifications.
- `spacing-08` 40px: Large gaps.
- `spacing-09` 48px: Header height, overflow menu cell.
- `spacing-10` 64px: Section gaps.
- `spacing-11` 80px: Large section gaps.
- `spacing-12` 96px: Very large gaps.
- `spacing-13` 160px: Empty layout spacing.

## Radius, shadow, breakpoints

- `radius-none` 0px: Default for every Carbon surface: buttons, inputs, tiles, modals, notifications are square.
- `radius-tooltip` 2px: Tooltips and assistive text.
- `radius-tag` 15px: Tags (pill): the only rounded control.
- `shadow-menu` 0 2px 6px 0 rgba(0, 0, 0, 0.3): Overflow menus, dropdown lists, tooltips, toast notifications. Tiles and cards have no shadow.
- `breakpoint-small` 319px: ns8-core $breakpoint-small.
- `breakpoint-medium` 671px: Form fields capped at 38rem above this; page toolbar left-aligned below.
- `breakpoint-large` 1055px: Side menu becomes fixed.
- `breakpoint-x-large` 1311px: ns8-core $breakpoint-x-large.
