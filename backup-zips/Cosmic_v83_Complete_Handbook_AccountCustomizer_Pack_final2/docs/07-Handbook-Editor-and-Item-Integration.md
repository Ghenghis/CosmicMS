# Handbook Editor & Item Integration

This uses your v83 item reference as structured data.

## Tables

- `handbook_items`:
  - One row per item: `itemId`, `name`, `category`, `meta`.

- `account_handbook_items`:
  - One row per planned or applied grant:
    - `account_id`, `itemId`, `source`, `created_at`.

## Typical Flow

1. Import items:
   - One-time script to parse your GM Handbook text and fill `handbook_items`.
2. Staff use `ui/handbook/editor.html`:
   - Search items (via your `/api/handbook`).
   - Add to a pack.
   - Target template code or account.
3. Backend (your small admin API) writes:
   - `account_handbook_items` entries for those selections.
4. A GM command / scheduled task:
   - Reads `account_handbook_items`,
   - Grants items using existing give-item helpers,
   - Optionally marks processed rows.

This keeps:
- Handbook content centralized,
- Grants explicit and auditable,
- UI/editor decoupled from core game logic.
