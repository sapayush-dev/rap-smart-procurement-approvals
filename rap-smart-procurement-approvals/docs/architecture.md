# Architecture

## Entities (CDS)
- `ZI_PR_HDR` (root): PR header (UUID key), status, requester, currency, total amount.
- `ZI_PR_ITEM` (child): composition to header; material, qty, price; computed line total.
- `ZI_SUPPLIER` (lookup): supplier master (demo table).
- `ZI_APPROVAL` (child of header): approval requests & decisions.

## Behavior
- Managed with draft.
- Determinations: calculate header total from items; set initial status; set timestamps.
- Validations: item qty>0, price>=0; header requires at least 1 item; spend limit by role.
- Actions: `approve`, `reject` on header (only when `status = 'SUBMITTED'`).

## Services
- `ZUI_PR_SRV` (OData V4) from projection views (ZC_*).
- Fiori Elements: List Report/Object Page. Metadata extensions annotate fields and actions.

## Security
- Instance-based authorization: only creator edits drafts; approvers can approve.
- Example via simple check class `ZCL_SP_AUTH` used in action implementations.

## Integration (optional)
- Outbound HTTP destination `WEBHOOK_SP`. Class `ZCL_SP_WEBHOOK_CLIENT` posts JSON to webhook on approval events.

## Testing
- ABAP Unit in `ZCL_SP_RULES_TEST`.

## Job (optional)
- Scheduled job `ZCL_SP_REMINDER_JOB` queries pending approvals and sends webhook notifications.
