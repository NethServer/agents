# NS8 patterns


- Page anatomy: title and description, a toolbar with the main page action as a tertiary or primary button, then tiles or a data table.
- One primary button per view. Secondary actions of rows and cards go in an overflow menu (kebab).
- Subscription-gated features: keep primary, page-level features visible but disabled, with an info inline notification explaining why. Secondary actions in overflow menus can be hidden.
- Notification severity follows consequence: info for forced but non-destructive outcomes, warning for risk of losing access or data, error when something failed.
- Errors appear where they happened: inside the card, modal or table that failed, with NsInlineNotification.
- Use only components that exist in `ns8-ui-lib` or `@carbon/vue` v2. For scores and levels use NsProgressBar; there is no dot-rating.
- Irreversible deletions of named objects use NsDangerDeleteModal (type the name to confirm).


## Page anatomy (ns8-core conventions)

- `h2.page-title` (`productive-heading-04`), 2rem top / 1.5rem bottom; optional `.title-description` (`text-02`) under it.
- Secondary pages: breadcrumb (1.5rem top), then `.subpage-title`.
- Toolbar: `.page-toolbar` right-aligned with `.page-toolbar-item` (left-aligned below 671px).
- Content in a `cv-grid` with `cv-row` / `cv-column`; cards are `cv-tile light` (or NsInfoCard / NsStatusCard) with 2rem bottom margin, white on the gray `ui-01` page.
- Application status pages: NsStatusCard / NsInfoCard grid, NsSystemdServiceCard per service, NsBackupCard, NsSystemLogsCard.

## States to cover

Loading (NsInfoCard `loading`, NsDataTable `isLoading`, skeletons), empty (NsEmptyState with the right pictogram), no search results (NsDataTable texts), error (NsInlineNotification kind error inside the failing card or modal), result of an async task (NsToastNotification), disabled and subscription-gated (disabled + info inline notification), destructive confirmation (NsDangerDeleteModal).
