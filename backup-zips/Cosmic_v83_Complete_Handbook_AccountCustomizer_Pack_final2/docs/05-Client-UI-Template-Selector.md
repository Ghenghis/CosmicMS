# Client UI – Template Selector

File: `ui/login/template-selector.html`

Usage:

- Integrate into your Cosmic-view launcher or web login page.
- On submit:
  - If a template is chosen and username has no `#`,
    JS rewrites username → `username#TEMPLATECODE`.
- Server receives `loginName` containing `#CODE`.
- `AccountCreationService.handlePostRegisterTemplate`:
  - Parses `CODE`,
  - Applies matching template on first successful account creation.

You can:

- Add more `<option>` entries matching `account_templates.code`.
- Restrict certain codes in `AccountCreationService` (e.g. donors, staff).
