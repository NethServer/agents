# NS8 components (ns8-ui-lib 2.2.x)

All `Ns*` components exported by `@nethserver/ns8-ui-lib`, grouped by use. Anything not listed here comes from `@carbon/vue` v2 (`cv-*`: select, radio button, date picker, search, breadcrumb, accordion, structured list, skeletons, tooltips, UI shell). Prefer the `Ns*` version when both exist (NsButton over cv-button, NsTextInput over cv-text-input, NsModal over cv-modal…).

| Group | Components |
|---|---|
| Actions | NsButton, NsDropdownAction, NsIconMenu, NsMenuItem |
| Forms | NsByteSlider, NsCheckbox, NsComboBox, NsComboSearchBox, NsMultiSelect, NsPasswordInput, NsSlider, NsTextInput, NsTimePicker, NsToggle |
| Navigation | NsPagination, NsProgress, NsTabs |
| Feedback | NsCircleTimer, NsEmptyState, NsInlineNotification, NsProgressBar, NsToastNotification |
| Data display | NsBackupCard, NsCodeSnippet, NsDataTable, NsInfoCard, NsMeterChart, NsPictogram, NsStatusCard, NsSystemLogsCard, NsSystemdServiceCard, NsTag, NsTile |
| Overlays | NsDangerDeleteModal, NsModal, NsWizard |
| Utilities | NsLottieAnimation, NsMenuDivider, NsSvg |

## Actions

### NsButton
Carbon v10 button wrapped by ns8-ui-lib with an optional icon and a built-in loading spinner.

**Props**: `kind` = `primary` · `secondary` (default) · `tertiary` · `ghost` · `danger` · `danger--ghost` · `danger--tertiary`; `size` = `default` · `field` · `sm`/`small` · `lg` · `xl`; `icon` (a Carbon icon component, 20px, 16px on `sm`); `loading` (spinner replaces the icon). Label goes in the default slot.

**Use**
- One `primary` per view or modal, for the main action. `secondary` is the library default and the Cancel in modal footers.
- `tertiary` with an Add icon for "Add destination", "Create backup"-type actions in page toolbars.
- `ghost` for low-emphasis actions inside cards and tables ("See details").
- `danger` only for the confirm button of a destructive modal (see NsDangerDeleteModal); `danger--ghost` for Delete inside overflow menus or rows.
- Set `loading` while the task runs and disable the button; never swap the label for "Loading…".

**Copy**: sentence case, verb first ("Save settings", "Add destination", "Create backup").

### NsDropdownAction
Button with a chevron that opens a menu of actions (extends CvOverflowMenu with a button trigger).

**Props**: `kind` (button kind, as NsButton), `up`, `offset`; slot `trigger` for the button label; menu entries are NsMenuItem / `cv-overflow-menu-item`.

**Use**
- Group several related page-level actions under one labelled button when a toolbar would get crowded.
- Put destructive entries last, after a divider, in danger style.

### NsIconMenu
Icon button that opens an overflow menu (extends CvOverflowMenu): the kebab menu of cards and table rows.

**Props**: `icon` (default overflow), `label` (tooltip and aria label), `flipMenu`, `up`, `offset`, `tipPosition`, `tipAlignment`.

**Use**
- Secondary actions of a row or card. Place it top-right in cards (`.top-right-overflow-menu`) and in the last table column.
- Subscription-gated secondary actions can be hidden here; primary ones stay visible and disabled on the page.
- Delete goes last, in danger style.

### NsMenuItem
Menu entry with an icon and label, for NsDropdownAction, NsIconMenu and `cv-overflow-menu`; NsMenuDivider draws a separator between groups.

**Props**: `label`, `icon` (Carbon icon, 16px); slot `icon`. NsMenuDivider has no props.

**Use**
- Use icons in all entries of a menu or in none.
- Separate destructive entries with NsMenuDivider and set the danger style on the item.

## Forms

### NsByteSlider
Slider for sizes in bytes, with MiB/GiB unit switch, human-readable tag and Unlimited option.

**Props**: `value`, `min`, `max`, `step`, `stepMultiplier`, `byteUnit` (`mib` · `gib`), `showMibGibToggle`, `showHumanReadableLabel` with `tagKind`, `showUnlimited` / `isUnlimited` with labels, `label`, `minLabel`, `maxLabel`, `invalidMessage`, `disabled`; events `change`, `byteUnit`, `unlimited`.

**Use**
- Quotas and storage limits. Use binary units (MiB, GiB) as the component does.

### NsCheckbox
Carbon checkbox with an optional info tooltip on the label.

**Props**: `value` / v-model, `label`, `checked`, `disabled`, `mixed`; `tooltip` slot.

**Use**
- Multiple independent choices, grouped under a `bx--label` legend.
- Checked fill is `interactive-04` (Blue NS).
- For a single setting that turns a feature on, prefer NsToggle.

### NsComboBox
Filterable single-select dropdown, optionally accepting a value typed by the user.

**Props**: `options` (`{name, label, value, description?, type?}`), `value`, `title`, `label` (placeholder), `helperText`, `invalidMessage`, `warnText`, `disabled`, `readonly`, `autoFilter`, `autoHighlight`, `acceptUserInput` with `userInputLabel`, `showItemType`, `showItemDescription`, `maxDisplayOptions`, `clearFilterLabel`, `marginBottomOnOpen`, tooltip props; slots `tooltip`, `helper-text`, `invalid-message`, `warn-text`; events `change`, `filter`.

**Use**
- Single choice among many options (nodes, users, domains). For fewer than about 5 fixed options a Carbon select or radio buttons are simpler.
- `acceptUserInput` when the value may not be in the list (e.g. a hostname).
- `marginBottomOnOpen` when the combo sits at the bottom of a modal, so the menu is not cut.

### NsComboSearchBox
Combo box whose options come from a search the consumer runs as the user types (server-side lookup).

**Props**: `results`, `loadingResults`, `resultsLimitReached` with `resultsLimitReachedLabel`, `noResultsLabel`, `value`, `title`, `placeholder`, `helperText`, `invalidMessage`, `warnText`, `disabled`, `autoHighlight`, `maxDisplayOptions`, tooltip props; events `search` (run the query), `change`, `filter`.

**Use**
- Large datasets that cannot be loaded upfront (users of a big domain).
- Say clearly when results are truncated and ask to refine the search.

### NsMultiSelect
Filterable multi-select dropdown that can show the selected items as tags under the field.

**Props**: `options`, `value` (array), `title`, `label`, `helperText`, `invalidMessage`, `disabled`, `filterable`, `selectionFeedback` (`top` · `fixed` · `top-after-reopen`), `showSelectedItems` with `selectedLabel` and `selectedItemsColor` / `filterTagKind`, `acceptUserInput`, `showItemType`, `showItemDescription`, `maxDisplayOptions`, aria labels, tooltip props; events `change`, `filter`.

**Use**
- Several choices from a long list (applications to back up, groups of a user).
- Turn on `showSelectedItems` when the user needs to review the selection: tags appear under the field.
- For a short fixed list use checkboxes instead.

### NsPasswordInput
New password plus confirmation fields with a live checklist of complexity rules.

**Props**: `value`, `newPasswordLabel`, `confirmPasswordLabel`, helper texts and invalid messages for both, `passwordShowLabel` / `passwordHideLabel`, `checkComplexity`, `minLength`, rule labels (`lengthLabel`, `lowercaseLabel`, `uppercaseLabel`, `numberLabel`, `symbolLabel`, `equalLabel`), `light`, `focus`, `disabled`; events `input`, `passwordValidation`.

**Use**
- Setting or changing a password. For entering an existing password use NsTextInput `type="password"`.
- Rules met show `ns-success` checkmarks, unmet ones `ns-disabled`; do not show them in red before the user submits.

### NsSlider
Carbon slider with numeric input, optional unit label and an "Unlimited" switch that disables the slider.

**Props**: `value`, `min`, `max`, `step`, `stepMultiplier`, `label`, `minLabel`, `maxLabel`, `unitLabel`, `showUnlimited` / `isUnlimited` with `unlimitedLabel` / `limitedLabel`, `invalidMessage`, `disabled`; events `change`, `unlimited`.

**Use**
- Bounded numeric settings where the range matters (limits, retention days).
- Offer `showUnlimited` instead of a magic value like 0 for "no limit".
- For sizes in bytes use NsByteSlider.

### NsTextInput
Text field with label, optional info tooltip next to the label, helper text, warning and invalid states; also the base of NsPasswordInput.

**Props**: `label`, `value` (v-model), `placeholder`, `helperText`, `invalidMessage`, `warnText`, `disabled`, `type` (`password` adds show/hide with `passwordShowLabel` / `passwordHideLabel`); `tooltip` slot for the info icon, positioned by `tooltipAlignment` / `tooltipDirection`.

**Use**
- Label always visible, sentence case, no colon. Mark optional fields with "(optional)", not required ones.
- Helper text explains format or effect; the error message replaces it and says what is wrong in a few words ("Invalid hostname").
- Put rules and examples in the label tooltip rather than in long helper text.
- Above 671px fields are capped at 38rem wide by ns8-core.
- On the gray `ui-01` page use `light` inputs (`field-02`, white); inside white `ui-02` cards and modals use the default `field-01`.

### NsTimePicker
24-hour time field (HH:MM) with a dropdown of times and a clear button.

**Props**: `value` (`HH:MM`), `label`, `hideClearButton`, `invalidMessage`, `dropDirection` (`down` · `up`); event `input`.

**Use**
- Scheduling (backup time, maintenance windows). Always 24-hour format.
- Pair with a Carbon date picker when a date is also needed.

### NsToggle
On/off switch for settings that take effect as a setting value, with an optional info tooltip after the label.

**Props**: `value` (v-model, boolean), `label`, `hideLabel`, `small`, `disabled`, `formItem` (default true); slots `text-left` / `text-right` for the state labels and `tooltip` for the info icon.

**Use**
- State labels are "Enabled" / "Disabled" (common i18n keys `enabled` / `disabled`).
- Use a toggle for a single binary setting inside a form saved with a button; use a checkbox for choices in a list.
- Default state must reflect the current configuration, never a suggestion.

## Navigation

### NsPagination
Carbon v10 pagination (extends CvPagination) with translatable labels; used inside NsDataTable.

**Props**: `numberOfItems`, `actualItemsOnPage`, `page`, `pageSizes`, `backwardText`, `forwardText`, `pageNumberLabel`, `pageSizesLabel`, `rangeOfTotalItemsLabel`, `ofTotalPagesLabel`, `backwardsButtonDisabled`, `forwardsButtonDisabled`.

**Use**
- Normally appears automatically under NsDataTable; use it standalone only for paged lists that are not tables.
- Sits flush under the table, same white surface.

### NsProgress
Step indicator for multi-step flows: complete, current and incomplete steps.

**Props**: `steps` (`[{id, label, secondaryLabel?, complete, invalid?, disabled?}]`), `stepId` (current step).

**Use**
- At the top of NsWizard content. Labels are nouns ("Destination", "Applications", "Schedule"), three to six steps.

### NsTabs
Carbon v10 tabs (extends CvTabs) with NS8 fixes for scrollable tab lists.

**Props**: those of `cv-tabs` (`container`, `selected`, …); each tab is a `cv-tab` with `label`, `selected`, `disabled`.

**Use**
- Split a page or a module's settings into peer sections ("General", "Network", "Advanced").
- 1.5rem bottom margin under scrollable tabs (ns8-core). Selected underline is `interactive-04`.
- Do not hide important actions in a non-default tab: put actions that apply to the whole page in the page toolbar.

## Feedback

### NsCircleTimer
Circular countdown that empties over a time limit.

**Props**: `timeLimit` (ms), `size`, `strokeWidth`, `color`.

**Use**
- Visualise a short expiry (join codes, OTP-like tokens), always with a text that says what expires.

### NsEmptyState
Centered pictogram (or Lottie animation), title and description for lists and pages with no content yet.

**Props**: `title`; slots `pictogram` (any NS pictogram, ExclamationMark by default) and `description`; `animationData` / `animationTitle` / `loop` to use a Lottie animation instead.

**Use**
- Title says what is missing ("No backup destination"); description says how to get started.
- Add the primary creation button below with class `empty-state-button` (2rem top margin), `empty-state-button-no-description` (1rem) when there is no description.
- Pick the pictogram that matches the object (Folder, HardDrive, Group, User…), see the Pictograms asset group of the artifact (source: `ns8-ui-lib`, `src/lib-components/pictograms/`).

### NsInlineNotification
Persistent in-page message tied to the page or section it sits in, with optional action button and loading state.

**Props**: `kind` = `info` · `success` · `warning` · `error`; `title`, `description` (HTML allowed), `showCloseButton`, `actionLabel` (emits `action`), `loading`, `lowContrast` (default true: NS8 inline notifications are always the light, low-contrast variant).

**Use**
- Severity follows consequence: `info` for a forced but non-destructive outcome (for example a password reset at next login), `warning` when the user risks losing access or data, `error` when something failed.
- Subscription-gated primary features stay visible in a disabled state with an inline notification that explains why; secondary actions in overflow menus can simply be hidden.
- Title states the fact in a few words; description adds cause or next step. No exclamation marks.
- 2rem bottom margin in pages (ns8-core `.cv-inline-notification`). Put error notifications inside the card or modal that failed, not at page top.
- Hide the close button when the condition is still true.

### NsProgressBar
Thin bar for usage meters and task progress, determinate or indeterminate, with optional status colors by threshold.

**Props**: `value` (0–100), `indeterminate`, `height` (default `5px`), `useStatusColors`, `warningThreshold` (70), `dangerThreshold` (90), `useHealthyColor` (true).

**Use**
- Resource meters (disk, memory, CPU) use status colors: `support-02` green below 70, `ns-warning-status` from 70, `danger-01` red from 90.
- Task progress uses plain `interactive-01`, without status colors.
- Always pair with a text value; color alone does not carry the state.
- This is the component to use for confidence or score indicators: there is no dot-rating in the library.

### NsToastNotification
Transient notification for task results, also listed in the NS8 notification drawer; can show task progress and an Abort action.

**Props**: `kind` = `info` · `success` · `warning` · `error`; `title`, `description`, `timestamp`, `actionLabel`, `showCloseButton`, `isRead`, `isProgressShown` + `progress`, `isCancelShown` with `cancelLabel` ("Abort"), `confirmCancelText`, `keepRunningLabel`, `confirmCancelLabel`.

**Use**
- Feedback for asynchronous tasks the user started (save, install, backup). Page-level conditions use NsInlineNotification instead.
- Title is the outcome ("Settings saved", "Backup failed"); description names the object.
- Show progress for long tasks and offer Abort only when the task can be stopped safely.

## Data display

### NsBackupCard
Card that summarises the backup status of an application: destination, last run status, completion time, duration, size.

**Props**: `title`, `moduleId`, `moduleUiName`, `repositories`, `backups`, `loading`, `coreContext`, `light`, and labels (`noBackupMessage`, `goToBackupLabel`, `repositoryLabel`, `statusLabel`, `statusSuccessLabel`, `statusNotRunLabel`, `statusErrorLabel`, `completedLabel`, `durationLabel`, `totalSizeLabel`, `totalFileCountLabel`, `backupDisabledLabel`, `showMoreLabel`, `multipleUncertainStatusLabel`).

**Use**
- On the status page of every NS8 application. Links to the cluster Backup page.
- When no backup is scheduled it shows `noBackupMessage` with the link to configure one.

### NsCodeSnippet
Carbon code snippet with copy button and expand/collapse for long content.

**Props**: `light`, `expanded`, `wrapText`, `disabled`, `hideCopyButton`, `hideExpandButton`, `moreText` / `lessText`, `copyTooltip`, `copyFeedback` ("Copied!"), `copyTipPosition`, `copyTipAlignment`, `feedbackAriaLabel`.

**Use**
- Commands, join codes, keys and other values the user copies. Text in `code-02`.
- Use `light` on the gray page.

### NsDataTable
Carbon data table with built-in search, sorting, pagination, loading skeleton, empty states and error state.

**Props**: `allRows`, `columns`, `rawColumns`, `sortable`, `isSearchable` with `searchLabel` / `searchPlaceholder` / `searchClearLabel`, `isLoading`, `skeletonColumns` / `skeletonRows`, `isErrorShown` with `errorTitle` / `errorDescription`, `noItemsTitle` / `noItemsDescription`, `noSearchResultsTitle` / `noSearchResultsDescription`, pagination labels (`itemsPerPageLabel`, `rangeOfTotalItemsLabel`, …), `pageSizes`. Rows are rendered by the consumer in the `data` scoped slot; extra content in `empty-state`.

**Use**
- Search sits above the table; pagination below it appears automatically.
- Row actions live in a last-column overflow menu (kebab, `bx--table-column-menu`); primary page actions stay in the page toolbar, not in rows.
- Status columns use NsTag. Never color the whole row.
- Provide both empty texts: no items yet, and no search results.

### NsInfoCard
Tile with centered icon, title, description and a content slot: the standard NS8 dashboard and overview card.

**Props**: `title`, `description`, `icon` (Carbon icon, 32px), `light`, `loading` (skeleton), `isErrorShown` / `errorTitle` / `errorDescription` (inline error in place of the content), `titleTooltip` with alignment/direction, `wrapTitle`; slots `content`, `menu` (overflow menu, top right), `titleTooltip`.

**Use**
- Cards are white `ui-02` tiles (`light`) on the `ui-01` gray page, square, no shadow, 2rem apart (1rem on small screens).
- Text is centered. Title in `productive-heading-03`, description in `text-secondary`.
- Put secondary actions in the `menu` slot (top-right overflow menu) and one ghost link-style action at the bottom.
- Show errors inside the card with `isErrorShown`, never as a page toast.

### NsMeterChart
Label, percentage and NsProgressBar with status colors: resource usage at a glance.

**Props**: `label`, `value` (0–100), `loading`, `progressBarHeight`, `warningThreshold` (70), `dangerThreshold` (90).

**Use**
- Node and cluster resource usage (CPU, memory, disks). Thresholds color the bar `support-02`, `ns-warning-status`, `danger-01`.

### NsPictogram
SVG wrapper (32×32 viewBox) for the NS pictograms; the pictogram itself goes in the default slot (`GearPictogram`, `FolderPictogram`…).

**Props**: `title` (accessible name), `width` / `height` (64), `color` (`currentColor`).

**Use**
- Empty states and onboarding, one pictogram per screen, 64px, `text-01`. The full set is in the Pictograms asset group of the artifact and in `ns8-ui-lib`, `src/lib-components/pictograms/`.

### NsStatusCard
Tile with a large number, a label and optional success / warning / error counters.

**Props**: `value`, `label`, `icon`, `light`, `loading`, `valueSuccess`, `valueWarning`, `valueError`, `successTooltip`, `warningTooltip`, `errorTooltip`.

**Use**
- Dashboard counters (applications, nodes, backups).
- Counter icons use the status classes: `.ns-success` (`support-02`), warning status (`ns-warning-status`), `.ns-error` (`danger-01`); each icon is paired with its number and a tooltip, never color alone.

### NsSystemLogsCard
Card that opens the System logs page pre-filtered on a node or application.

**Props**: `title`, `description`, `buttonLabel`, `router`, `context`, `nodeId`, `moduleId`, `searchQuery`, `maxLines`, `startDate`, `startTime`, `endDate`, `endTime`, `followLogs`, `light`.

**Use**
- On application and node status pages, next to the service cards.

### NsSystemdServiceCard
Small card with a systemd service name and its state as tags (active / inactive / failed, enabled / disabled).

**Props**: `serviceName`, `active`, `failed`, `enabled`, `icon`, `light`, labels `activeLabel`, `inactiveLabel`, `failedLabel`, `enabledLabel`, `disaledLabel` (sic, as in the code).

**Use**
- In application status pages, one card per service, in a grid.

### NsTag
Pill label for status and categories, optionally with an icon or as a removable filter.

**Props**: `label`, `kind` = `red` · `magenta` · `purple` · `blue` · `cyan` · `teal` · `green` · `gray` · `cool-gray` · `warm-gray` · `high-contrast`; `size` (`sm`), `icon`, `filter` (removable, emits `remove`), `disabled`.

**Use**
- Status in tables and cards: `green` Enabled/Running, `gray` Disabled, `red` Error, `blue` for roles such as Leader.
- Short labels, one or two words, sentence case.
- Tags are the only rounded element (`radius-tag`); everything else is square.
- Colors come from the `tag-background-*`, `tag-color-*`, `tag-hover-*` tokens.

### NsTile
Carbon tile (extends CvTile) with optional icon, footer icon, centered and large layouts.

**Props**: `kind` (`standard` · `clickable` · `selectable` · `expandable`), `selected`, `icon`, `footerIcon`, `centered`, `large`, `light`, `disabled`.

**Use**
- `selectable` tiles to choose one option among a few visual alternatives (backup destination type, installation mode); selected border and check are `interactive-04`.
- `clickable` tiles for navigation, with an arrow `footerIcon`.
- Use `light` on the gray page. For overview cards use NsInfoCard.

## Overlays

### NsDangerDeleteModal
Danger modal that requires typing the object name before the delete button enables.

**Props**: `isShown`, `name` (text to type), `title` ("Confirm deletion"), `warning` ("Please read carefully"), `isWarningShown`, `description`, `typeToConfirm`, `cancelLabel` ("Cancel"), `deleteLabel` ("I understand, delete"), `isErrorShown` / `errorTitle` / `errorDescription`, `loading`; slots `description`, `explanation`; events `confirmDelete`, `hide`.

**Use**
- Only for irreversible deletions of named objects (applications, nodes, domains, destinations). Reversible actions use NsModal with a normal primary button.
- Description names the object in bold and states what is lost.
- The danger button stays disabled until the typed text matches `name`.

### NsModal
Carbon modal with NS8 additions: loading state on the primary button, danger kind, size options.

**Props**: `visible`, `size` (`xs` · `sm` · default · `lg`), `kind` (`danger`), `isLoading`, `primaryButtonDisabled`, `hideOnClickOutside` (false), `closeAriaLabel`; slots `label`, `title`, `content`, `primary-button`, `secondary-button`; events `primary-click`, `secondary-click`, `modal-hidden`.

**Use**
- Focused edits and confirmations. Long multi-step flows use NsWizard.
- Footer: secondary "Cancel" on the left, primary action on the right with a specific verb ("Save", "Add destination").
- Errors from the request go in an NsInlineNotification inside the modal content.
- Clicking outside does not close the modal (`hideOnClickOutside` false) to avoid losing input.

### NsWizard
Modal for multi-step flows (extends NsModal): Cancel, Previous and Next in the footer, NsProgress in the content.

**Props**: `visible`, `size`, `cancelLabel`, `previousLabel`, `nextLabel`, `isPreviousDisabled`, `isNextDisabled`, `isCancelDisabled`, `isNextLoading`, `isPreviousShown`, `isCancelShown`, `isLastStep`, `autoHideOff`, `closeAriaLabel`; slots `label`, `title`, `content`; events `cancel`, `previousStep`, `nextStep`.

**Use**
- Flows of three or more steps (schedule backup, add destination, install application). Short edits use NsModal.
- On the last step the Next label becomes the specific action ("Schedule backup").
- Validate the current step on Next and keep the user on it with inline errors.

## Utilities

### NsLottieAnimation
Plays a Lottie animation (ns8-ui-lib ships `gears`, `rocket`, `ghost`, `ghost-dark-bg` via LottieService). Props: `animationData`, `refName`, `loop`, `autoPlay`, `animateOnHover`. Used by NsEmptyState in place of a pictogram; keep animations to empty states and long waits.

### NsMenuDivider
Separator line between groups of NsMenuItem entries in an overflow menu; no props. See NsMenuItem.

### NsSvg
Renders a Carbon icon component as inline SVG; used internally by NsButton, NsInfoCard and the cards. Props: `svg` (icon component). Use Carbon icons directly in consumer code.

