# Demo Script — Smart Procurement Approvals

## 🎥 1-Minute Loom Walkthrough

**Opening (0-10s)**  
“Hi, this is a quick demo of my *Smart Procurement Approvals* app built on SAP BTP RAP. It’s a draft-enabled procurement workflow with approvals and real-time validations.”

**Show list report (10-25s)**  
- Open the Fiori List Report from the service binding.  
- Point to PR headers with total amounts and statuses.  
- Highlight the smart UI annotations (selection fields, totals, status).  

**Show object page & action (25-45s)**  
- Click into one PR → show items with line totals auto-calculated.  
- Trigger the **Approve** action → status changes → determination updates totals.  
- Mention: “Instance-based authorization ensures only approvers can run this action.”  

**Close with integration & analytics (45-60s)**  
- Mention webhook integration class (`ZCL_SP_WEBHOOK_CLIENT`) for outbound events.  
- Show the analytics query `ZC_PR_SPEND_QUERY` (PR spend cube).  
- Close with: “This demonstrates end-to-end RAP design with actions, validations, integration, and analytics.”
