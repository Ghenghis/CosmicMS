# In-Game Features – Account Manager

## NPC: 9000010_AccountManager

Location: `scripts/npc/9000010_AccountManager.js`

Behavior:

- Shows:
  - Account ID
  - Current default template (name, code, max chars) if configured
  - Hint to use `@account`

Safe by default: no character creation or deletion logic here.

## `@account` Command

Implemented in `AccountInfoCommand`:

- Prints:
  - Account ID
  - Default template info (if any)
  - Number of characters on account

Use this to quickly validate templates after integration.
