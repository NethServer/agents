---
name: nebula-frontend
description: 'Use when writing, changing or reviewing the frontend of a Nethesis product, or checking that a page, a component or a whole project follows the Nebula Design System: pages, components, forms, tables, modals, notifications, colors, dark theme, icons, interface text and translations, also from a Figma link, a mockup image or a description. Covers Vue 3 projects with Tailwind CSS and @nethesis/vue-components (My Nethesis, NethSecurity, the NethServer 8 user manager), changes to @nethesis/vue-components itself, and, for text, icons, colors, typography and accessibility only, frontends built with other stacks, such as the React apps of NethVoice CTI and NethLink. For NethServer 8 modules built with Vue 2 and Carbon, only the text rules apply.'
---

# Nethesis frontend

Write and review frontend code that follows the Nebula Design System. Before writing code,
read the reference files that the map below gives for your task, and only those.

## Scope

Find the frontend's `package.json` (in My Nethesis, `frontend/package.json`) and check its
dependencies:

- **Vue 3, Tailwind CSS and `@nethesis/vue-components`**: the whole skill applies, NethServer 8
  apps built this way included.
- **`@nethesis/vue-components` itself** (its `name`): the design rules apply to its components.
  Its texts are props with English defaults, not i18n keys, and it has no installed version to
  check. See `references/library.md`.
- **Vue 2 with Carbon (`@carbon/vue`, `carbon-components`, `carbon-components-vue`) or
  `@nethserver/ns8-ui-lib`**: NethServer 8, its core or a module, which follows the Carbon
  Design System. Say so, and apply only the writing guidelines and the glossary
  (`references/text.md`), with the text checks of `references/review.md`.
- **Another stack, such as React** (NethVoice CTI, NethLink): apply the rules for text, icons,
  typography, accessibility and foundations. For colors, no hex or arbitrary values: use the
  project's theme, and report its colors whose values differ from the token's in `colors.json`.
  Keep the project's own components, comparing their behavior with the matching `Ne*` component
  (`references/components.md`). The checks of `references/review.md` find the file types
  (`*.tsx`) from `package.json`.

## Sources

1. **`@nethesis/vue-components`**, its components and patterns, documented in the Storybook
   (https://nethesis.github.io/vue-components/). The main source. `references/components.md`
2. **Writing guidelines and glossary** of the Nebula Design System. `references/text.md`
3. **Icons, colors and foundations**: `icons.json` for the icon of each meaning; colors and
   foundations only when the task needs them, such as a color that is not in the project yet, a
   text style, an icon size, a shadow. `references/colors.md`, and
   https://nethesis.github.io/nebula-design-system/foundations.json for the rest.

The Storybook and the design system site are built in the browser: fetching their pages returns
no content. Read the plain files instead, all listed in
https://nethesis.github.io/nebula-design-system/llms.txt. Fetch them with `curl -s` and filter
the JSON files with `jq`: a tool that summarizes a page loses the field names.

## When sources disagree

1. The project's `AGENTS.md` or `CLAUDE.md`, and the files and skills it points to, win on how
   the project works: structure, commands, tests, i18n files (but English keys are always added,
   `references/text.md`), validation, the installed version of `@nethesis/vue-components`. If
   one of them is empty, or a file it points to is missing, say so, look for a file with the same
   name elsewhere (`.agents/skills/`), and go on with what exists. When the file is long, read
   its headings first, then the sections about the frontend, i18n, checks and skills.
2. The design system wins on design: components, colors, typography, icons, interface text and
   terms. When a project file contradicts it, follow the design system and say so in your
   answer.
3. The writing guidelines, the glossary and the color tokens win over the code of a pattern or a
   story. Follow the rule, and say in your answer which pattern breaks it.
4. The project's existing code settles what the design system leaves open, such as a choice
   between two components that both fit. It never wins over a rule: write new code by the rules
   even when the code around it breaks them, add new i18n keys instead of reusing texts that
   break the writing guidelines, and report the existing code instead of copying it.
5. A mockup, a Figma frame or a prototype is a draft of one screen: it settles the layout and
   the content of that screen, not the rules. It can contain mistakes. When it disagrees with
   several existing pages or components, such as a different component or text for the same
   job, do not follow it silently: follow the existing pages, warn the user, and say so clearly
   in your answer. When it drops data or behavior that the existing screen has, such as a column
   or a state, ask; if you cannot ask, keep it and list it.

## Reference map

| Task | Read |
|---|---|
| Choosing a component or a pattern, its props, slots and events, forms, loading and error states, layout, deprecated components, the installed version, a new project | `references/components.md` |
| Labels, titles, descriptions, buttons, empty states, modals, notifications, validation messages, terms, Italian translations, i18n files, texts that name another label | `references/text.md` |
| Colors, semantic tokens, `main.css`, dark theme, primary palette of the product | `references/colors.md` |
| Building a screen from a Figma link, a mockup image, an HTML prototype or a description | `references/mockups.md`, then `references/components.md` and `references/text.md`, and `references/colors.md` for a color the project lacks |
| Reviewing a component, a page or a project against the design system | `references/review.md`, and the files it points to for the checks in scope |
| Adding or changing a component, a story or a pattern of `@nethesis/vue-components` itself | `references/library.md`, and the files it points to |

## Always applies

- Use a pattern or a component of `@nethesis/vue-components` before writing your own markup.
  Change it through its props and slots, not by overriding its classes. (`references/components.md`)
- Never use a deprecated component, prop or function in new code: `deprecated` in
  `components.json`, `@deprecated` in the installed package. (`references/components.md`)
- Colors are the semantic tokens of the design system, with a value for the light and one for
  the dark theme: the project's semantic class for the token, added to the project when it is
  missing, or the token's Tailwind classes for a one-off color. No hex values or arbitrary
  colors in templates. (`references/colors.md`)
- Text uses only two weights of Poppins: `font-normal` and `font-medium`. Never `font-semibold`
  or `font-bold`.
- Icons: the icon that https://nethesis.github.io/nebula-design-system/icons.json gives for the
  meaning (create, edit, delete, download, status…), from the package of its `pack`, and never
  an icon it lists under `avoid`. For a meaning it does not list, a new icon: a Font Awesome
  Solid icon that no other meaning uses, or a custom icon of `customIconsWithoutMeaning`. Point
  it out in your answer and in the pull request, so that the UX team can review it. An icon next to a text label gets `aria-hidden="true"`; an icon
  without text needs an accessible label, and a tooltip unless it is a common icon button: the
  row or card menu (ellipsis), a chevron that opens a menu or expands, the X that closes a
  modal, a drawer or a notification.
- Import each icon from the package of its pack and pass the imported object to
  `FontAwesomeIcon`:

  ```vue
  <script setup lang="ts">
  import { faTrash } from '@fortawesome/free-solid-svg-icons'
  </script>

  <template>
    <FontAwesomeIcon :icon="faTrash" aria-hidden="true" />
  </template>
  ```

  Never import a whole icon pack. Do not register icons with `library.add()` to use them by name
  (`:icon="['fas', 'trash']"`, `icon="fa-solid fa-trash"`): a wrong or unregistered name fails
  only at runtime, with an empty space instead of the icon, and the imports no longer show which
  icons a file uses. In a project that already does it, write the new code with imports, and
  convert the existing code only when asked.
- Server data: when `package.json` has a data-fetching library, `@pinia/colada` or
  `@tanstack/vue-query`, read and change server data through it, as the existing code does: a
  query to read, a mutation to change, then invalidate the queries whose data changed. Don't call
  the API in a component or a store and track its loading and error state by hand. Don't add
  such a library to a project that lacks it.
- Before adding or changing how a part of the page shows that it loads, fails or is empty (a
  skeleton, a spinner, a progress bar, an error, an empty state), read
  https://nethesis.github.io/nebula-design-system/loading-and-errors.md: it decides which
  indicator goes where, and after how long.
- Style with Tailwind classes on the spacing scale (`p-4`, `gap-6`): no `style` attributes, and
  no arbitrary values (`w-[137px]`) unless nothing else works. Use the class names of the
  project's Tailwind version: a Tailwind CSS 4 project (`@import "tailwindcss"` in its CSS, no
  `tailwind.config.js`) takes `wrap-break-word`, `shrink-0`, `grow`, `text-ellipsis`,
  `outline-hidden`, `shadow-xs` and `rounded-xs` where Tailwind 3 had `break-words`,
  `flex-shrink-0`, `flex-grow`, `overflow-ellipsis`, `outline-none`, `shadow-sm` and
  `rounded-sm`, and an opacity modifier (`bg-gray-900/50`) instead of `bg-opacity-50`. The
  opacity classes do nothing in Tailwind 4, and `shadow-sm`, `rounded-sm` and `outline-none`
  give another size or style there; the other Tailwind 3 names still work, but are deprecated.
- Every user-facing string goes in the i18n files, written by the writing guidelines with the
  terms of the glossary. (`references/text.md`) This includes the props of `Ne*` components that
  end in `Label` (`clearSearchLabel`, `closeAriaLabel`, `noOptionsLabel`…): their defaults are
  English, so pass each one that the component shows in the way you use it, such as the close
  label when there is a close button.
- Interactive elements must work with the keyboard and keep a visible focus ring, with the
  classes of the focus ring in `foundations.json` for both themes. A click handler goes on a
  button or a link, never on a `div`, a `span` or a table row, and a link (`NeLink`, `<a>`)
  needs an `href`: for an action, use `NeButton`. Form fields need a label. A control that shows
  only on hover also shows with the focus, and its action is also where touch screens reach it,
  such as the row menu. The other accessibility rules, such as no text dimmed with opacity, no
  status shown by color alone, targets of at least 24 × 24 px and the same result with every
  input, are in https://nethesis.github.io/nebula-design-system/accessibility.md.

## Before you finish

After writing or changing code:

1. Run the project's checks with the scripts of its `package.json`: lint, type-check and tests
   (in My Nethesis, `npm run pre-commit` in `frontend`, which also formats the files; in
   vue-components, the checks of `references/library.md`).
2. Run `scripts/review-checks.sh` on the files you changed (`references/review.md`).
3. Check the result in the light and the dark theme, at desktop and phone width, and with the
   keyboard: every new control reachable with Tab, with a visible focus ring. Use the running
   app when it can run where you work; a product that needs a login and a backend often cannot.
   A component that gets its data through props can then be mounted alone in a temporary page
   with the app's plugins (i18n, store, router). A page that loads its own data, or needs the
   signed-in user and route parameters, cannot without mocking them all: list these checks for
   the developer instead.
   In a headless browser, `(hover: hover)` is false, and Tailwind applies `hover:` classes only
   inside that media query: check hover styles in a real browser, or say that you could not.

Say which of these you could not do.
