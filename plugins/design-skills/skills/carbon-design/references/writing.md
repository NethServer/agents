# NS8 UI copy

The writing guidelines and the glossary of the Nebula Design System apply to NethServer 8 too:
read them live, as the plain files listed in https://nethesis.github.io/nebula-design-system/llms.txt
(`writing-guidelines.md` and `glossary.json`). If the fetch is refused, clone
`https://github.com/nethesis/nebula-design-system` read-only into a scratch folder and read
`content/writing-guidelines.md` and `glossary.yaml`. Don't rebuild them from memory: if neither
works, apply the rules below and mark the copy as "to check against the guidelines".

The rules below add the NS8 specifics. For terms the glossary doesn't have, reuse the existing
strings in `ns8-core/core/ui/public/i18n/en/translation.json` (and the module's own
`ui/public/i18n/en/translation.json`). Where an existing NS8 string differs from the guidelines,
such as `See details` instead of `Details`, follow the guidelines for new text and list the old
string in the handoff.

- UI copy is English, sentence case, no final period on labels and buttons.
- Buttons start with a verb and name the object: "Add destination", "Create backup", "Save settings". Cancel is "Cancel".
- Common strings: "Enabled" / "Disabled", "Copy to clipboard", "Show more" / "Show less", "Reset filters".
- Empty states: title names what is missing ("No backup destination"), description says how to start ("Add or import a destination to schedule backups.").
- No exclamation marks except the existing "Copied!" feedback; no "please", no "OK".
- Notification titles state the fact; descriptions add cause or next step.
- Strings live in vue-i18n locale files: add English only and list new keys for translation.

## Iconography

- Carbon icons from `@carbon/icons-vue` v10: 16px in small controls and table cells, 20px in buttons and notifications, 32px at the top of NsInfoCard.
- Empty states and onboarding use the NS pictograms (Pictograms asset group of the artifact; source: `ns8-ui-lib`, `src/lib-components/pictograms/`): 32×32 viewBox, drawn at 64px, single ink `text-01` / `currentColor`.
- The NS8 logo is the white "ns" mark on a Blue NS disc (Logos asset group of the artifact; source: `ns8-core`, `core/ui/src/assets/logo.png`): use it, don't redraw it.
- No emoji in the UI.
