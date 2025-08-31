![Build](https://img.shields.io/badge/build-passing-brightgreen)
![Tests](https://img.shields.io/badge/tests-ABAP%20Unit-green)
![License](https://img.shields.io/badge/license-MIT-blue)
[![Demo Video](https://img.shields.io/badge/demo-Loom-orange)](https://www.loom.com/share/YOUR_VIDEO_ID)

---
# Smart Procurement Approvals (RAP, OData V4, Fiori Elements)

Recruiter-friendly RAP reference app that demonstrates:
- Draft-enabled transactional processing (PR Header/Items)
- Actions (Approve/Reject), determinations (total calc), validations (limits)
- Instance-based authorizations (creator vs approver)
- Fiori Elements UI via annotations
- ABAP Unit tests and demo data generator
- Optional outbound HTTP integration (webhook) using a communication arrangement/destination

## High-level Modules
- Domain: Purchase Requisition (Header/Items), ApprovalRequest, ApprovalDecision, Supplier
- RAP: CDS Data Definitions, Behavior Definitions/Impl, Service Definition & Binding
- UI: Fiori Elements (List Report / Object Page) using annotations
- Tests: ABAP Unit for total calculation and limits
- Ops: Job template (optional) for reminder notifications

## Quick Start (for GitHub)
1. Create a new GitHub repo and push this folder (see `git` commands below).
2. In your BTP ABAP Environment (trial or enterprise), create a transportable package `ZPKG_PR_APPROVALS`.
3. Recreate the artifacts in ADT by copying the source files under `src/` into corresponding ADT objects:
   - DDL Source (Data Definition)
   - Behavior Definition (.bdef) & Behavior Implementation class
   - Metadata Extension (.mdx)
   - Service Definition & Binding
   - ABAP classes for tests & demo data
4. Activate in dependency order (DDLs → BDEF → Impl → Service Def → Service Binding).
5. Run the Fiori preview from the Service Binding.
6. (Optional) Create an outbound HTTP destination (e.g., `WEBHOOK_SP`) and update class `ZCL_SP_WEBHOOK_CLIENT` with the destination name.

## Demo
- Run class `ZCL_SP_LOAD_DEMO_DATA` (IF_OO_ADT_CLASSRUN) to insert sample PRs.
- Open Fiori preview → approve/reject → totals auto-calc via determinations.

## Git commands
```bash
git init
git add .
git commit -m "Initial: Smart Procurement Approvals (RAP)"
git branch -M main
git remote add origin <YOUR_GITHUB_REPO_URL>
git push -u origin main
```

## What recruiters will see
- Clean repository with architecture docs, screenshots (add yours in `/docs/images`), and testable business logic.
- Modern ABAP Cloud patterns (managed RAP, OData V4, annotations, unit tests).


---

## 🎥 Demo video
Add your Loom link here: [▶ Watch 60‑sec demo (Loom)](https://www.loom.com/share/YOUR_VIDEO_ID)

Screenshots/GIFs are available in `/docs/images` (replace placeholders with real captures).

## 🔐 Security
This app demonstrates **instance-based authorizations** using RAP (`authorization master ( instance )`) together with a lightweight check class (`ZCL_SP_AUTH`). In real projects, map your **IAM roles** (e.g., *PR_REQUESTER*, *PR_APPROVER*) to application roles and evaluate them in action implementations. Typical rules:
- **Creator-only draft edits** until submission
- **Approver-only actions** (`Approve`, `Reject`)
- **Read access** limited to own or assigned PRs

## 🚀 Stretch goals implemented
- **Analytics CDS cube** for PR spend (`ZI_PR_SPEND_CUBE`) with a query projection (`ZC_PR_SPEND_QUERY`)—ready for Fiori Analytical apps.
- **Webhook integration** scaffold (`ZCL_SP_WEBHOOK_CLIENT`), for outbound event notifications.
- **ABAP Unit** sample and a demo data loader to show testability and quick demo.
