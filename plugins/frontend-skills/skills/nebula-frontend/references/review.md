# Reviewing against the design system

Review what was asked: a component, a page, or the whole frontend. Report the problems; change
code only if asked to.

## Mechanical checks

Run `scripts/review-checks.sh`, in the folder of this skill, first. Run it from the frontend
folder, the one with `package.json` (in My Nethesis, `frontend`; in NethServer 8 core,
`core/ui`), and pass the files or folders in scope (default `src`):

```bash
bash <skill folder>/scripts/review-checks.sh src/views/CustomersView.vue src/components/customers
```

It finds the English i18n file, the kind of project and its data-fetching library from
`package.json`, and prints one section for each check, with `none` when nothing matches:

- in every project: i18n keys the code uses that the English file lacks, links between i18n
  texts (`@:{'key'}`, `$t(key)`) to a key that their language file lacks, and terms the glossary
  lists under avoid;
- not in NethServer 8 projects built with Carbon, which get only the text checks: font weights,
  hex and arbitrary colors, `style` attributes and arbitrary values, text dimmed with opacity,
  click handlers on elements that are not buttons or links, links without an address,
  `aria-label` on elements that show text, icons not imported one by one, `circle-*` icons
  inside a badge, focus rings of the primary palette with a shade other than 300 in the dark
  theme, and, in Tailwind CSS 4 projects, Tailwind 3 class names: the opacity classes such as
  `bg-opacity-50`, which do nothing there, and, in a section of their own, deprecated names that
  still work, such as `break-words` and `flex-shrink-0`;
- only in projects that use `@nethesis/vue-components`: raw elements that usually have a
  component and date pickers of other libraries (not in vue-components itself), deprecated
  components, and the `@deprecated` lines of the installed version (of `src` in vue-components).

Pass `--en <file>` when it finds no English file, and `--text-only` to run only the text checks.
The matches are candidates, not certain problems: read each one before reporting it.

Search the files in scope for each name of the deprecated section. A class from
`foundations.json` that looks like an arbitrary value, such as the drawer shadow, is a token, not
a problem. An `aria-label` that starts with the visible text, such as `Show password` on a
`Show` button, is right.

Review the files in scope. When a component they import from the project has problems, report
them apart and briefly, without reviewing the whole component.

When a whole project uses the same pattern, such as icons named by string in every file, report
it once for the project with a few examples, not line by line.

## What to check

- **Components**: custom markup where a component or a pattern exists; classes that override a
  component instead of using its props; deprecated components; what breaks
  https://nethesis.github.io/nebula-design-system/layout.md, such as more than one `primary`
  button in a view or dialog, card action buttons pushed to the right edge, a notification about
  a field below it, or a side menu or a top bar that differs from the app shell.
- **Colors**: hex or arbitrary values; Tailwind palette classes where the project defines a
  semantic color for that role; palette names instead of `primary-*`; colors without a dark
  theme value (`references/colors.md`). In a project with its own theme, such as one built with
  another stack, its colors whose values differ from the token's in `colors.json`.
- **Typography**: weights other than `font-normal` and `font-medium`; sizes outside the text
  styles of `foundations.json`.
- **Icons**: icons not from Font Awesome Solid or the Nethesis packages; icons not imported
  one by one (whole packs, `library.add()`, names as strings); an icon that differs from the one
  `icons.json` gives for that meaning, or that it lists under `avoid`; a new icon, for a meaning
  that `icons.json` does not list, that the pull request does not point out (a new icon is
  allowed: report it so that the UX team can review it); a `circle-*` icon inside a badge; decorative icons without
  `aria-hidden="true"`; icon-only buttons without an accessible label, or without a tooltip
  when they are not common icon buttons (the row or card menu, a chevron that opens a menu or
  expands, the X that closes a modal, a drawer or a notification), as in Buttons and actions of
  the writing guidelines.
- **Text**: literal strings instead of i18n keys; values written into an i18n string instead of
  passed as parameters, such as a minimum length; texts that break the writing guidelines; terms
  the glossary lists under `avoid` (`references/text.md`); server messages shown where the
  writing guidelines ("Error messages") want a text from the i18n files: a field error that is
  not turned into a key, or a network error or a 5xx that reaches the user as it is, such as
  `error.message` bound to the description of a notification with nothing in the project that
  replaces it (look for an HTTP interceptor first); the message of a 4xx with no field is right
  as it is; i18n keys the code uses that the English file lacks; a text that repeats the label of
  another element, such as `then choose Change manager again`, instead of linking its key, and a
  link to a key that a language file lacks (`references/text.md`); props of `Ne*` components that
  end in `Label` left to their English default in a project with i18n. List them for a component
  with `grep -oE '\b[a-z][a-zA-Z]*Label\b'
  node_modules/@nethesis/vue-components/dist/components/<Name>.vue.d.ts | sort -u`.
- **Italian translations**: when developers edit the Italian file (`references/text.md`), check
  it too: terms the glossary lists under `avoid.it`, translations other than its `it`, and the
  Italian rules of the writing guidelines. When only Weblate edits it, report these for the
  translators.
- **Server data**, when the project has a data-fetching library (the script prints it): API
  calls in a component or a store, with loading and error state handled by hand, where a query
  or a mutation of the library fits; mutations that leave stale the queries whose data they
  change.
- **Loading and errors**, by the rules of
  https://nethesis.github.io/nebula-design-system/loading-and-errors.md, for each part of the page
  that shows server data, not for each call: report a part that shows nothing, or its empty state,
  while it loads; an empty state after a load that failed; a load error that the user never sees
  (only logged, or swallowed) or sees only in a toast when the error is about one part of the page
  (a toast as well as the inline error is fine); a part that goes back to the skeleton on every
  refresh, such as a table whose query changes key with each filter, sort or page and does not
  keep the previous data; a refresh indicator that moves the layout, such as a spinner that
  wraps the filters of a toolbar; a refresh spinner that shows at once or hides before 500 ms,
  such as one created and destroyed with `v-if` on the loading state; a button that starts a
  write action without its `loading` state. Before reporting a call, check whether another call
  of the same part already shows its states, as with calls in parallel, and skip calls that show
  nothing, such as prefetches.
- **Row actions**, by "Tables" in https://nethesis.github.io/nebula-design-system/layout.md: a
  table whose objects have a page of their own, where a row has no *Details* button (`tertiary`,
  eye icon) before its menu, as when only the name links to the page.
- **Detail pages**, by "Page" in https://nethesis.github.io/nebula-design-system/layout.md: a
  detail page without the breadcrumb above its title, or with a back link or button to its list
  (`Back`, `Go to <list>`, an arrow-left link) instead of it.
- **Empty state background**, by "Empty state" in
  https://nethesis.github.io/nebula-design-system/loading-and-errors.md: an `NeEmptyState` on the
  page, in place of a table or a list, without `bg-white dark:bg-gray-950`, or with a class that
  does not override its default gray, such as `bg-elevation-0`.
- **Dashboard cards**, by "Dashboard" in
  https://nethesis.github.io/nebula-design-system/layout.md: a card whose title is in capitals
  (`uppercase`, `uppercaseTitle`, `toUpperCase()`) or whose colors are not the tokens of that
  section, and a counter whose number is not a link to the list it counts.
- **Table pagination**, by "Tables" in
  https://nethesis.github.io/nebula-design-system/layout.md: a paginated table that does not
  start at 10 rows or lacks some of the sizes 5, 10, 25, 50 and 100, that forgets the size the
  user chose when the page opens again, or that stays on its page after a new size, a search or
  a filter.
- **Order of the filters**, by "Tables" in
  https://nethesis.github.io/nebula-design-system/layout.md: a filter of a toolbar placed before
  a filter whose choice changes its options. A recommendation: report it as **low**, and skip it
  when the filter that comes first is the one used most.
- **Accessibility**, by the rules of
  https://nethesis.github.io/nebula-design-system/accessibility.md: form fields without a label,
  or a label linked to the wrong field (two fields with the same `id`); click handlers on
  elements that are not buttons or links, and links without an `href` (`NeLink` with only
  `@click`), which the keyboard cannot reach; focus rings removed without a replacement, or
  with a shade of the primary palette other than 300 in the dark theme, such as
  `dark:focus:ring-primary-200`; an `aria-label` that replaces the visible text of a link or a
  button instead of containing it; text dimmed with opacity (`text-gray-900/60`, `opacity-70`),
  except on disabled controls, soft-deleted or turned-off items included (they take the tertiary
  neutral text and icon tokens and a status); status shown by color alone; overlays built by hand instead of `NeModal` or
  `NeSideDrawer`; a failed validation that does not move the focus to the first invalid field; a
  `lang` attribute that does not follow the interface language; a control shown only on hover
  that the keyboard cannot reveal, or whose action touch screens cannot reach anywhere else; an
  icon button smaller than 24 × 24 px; a control whose result changes with the input, such as a
  tap that does something else than a click.

## Report

Group the problems by file, most serious first. For each one give:

- the severity: **critical** (broken or inaccessible for some users), **high** (wrong component,
  color or text the user sees), **medium** (inconsistent with the design system, but works),
  **low** (style or naming). For example: a control that the keyboard cannot reach, with no
  other way to do the same thing, is critical; text below the WCAG AA contrast, a deprecated
  component, an i18n key path shown to the user and a term the glossary lists under `avoid` are
  high; a gray one step away from the token, an icon other than the one of its
  meaning and an English label that screen readers read in the Italian interface are medium;
- `path:line`;
- the problem, in one sentence;
- the rule it breaks, with a link to its source. Components and patterns, glossary terms, icon
  meanings and color tokens have their own `link` in `components.json`, `glossary.json`,
  `icons.json` and `colors.json`. A section of the writing guidelines is
  `https://nethesis.github.io/nebula-design-system/?page=writing-guidelines#<heading>`, with the
  heading written lowercase with hyphens (`#buttons-and-actions`). For a rule that comes only from this
  skill, cite the skill;
- the fix, as a short code change when it is obvious.

End with what you did not check, if anything. A review does not run the app: list the checks of
"Before you finish" in SKILL.md that the developer should do after the fixes.
