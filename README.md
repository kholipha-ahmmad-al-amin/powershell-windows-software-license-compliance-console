# PowerShell Windows Software License Compliance and Renewal Console

## The Problem

Windows software inventory and license entitlements drift apart over time, making overuse, renewal deadlines, and procurement decisions difficult to identify early.

## The Solution

This PowerShell 7 console compares installed software with entitlement records, detects overuse, highlights renewal windows, supports exception workflows, and exports structured compliance reports.

## Live Demo & Tech Stack

| Layer | Technologies |
|---|---|
| Runtime | PowerShell 7 |
| Inventory | Product installation and entitlement records |
| Policy | Overuse detection and renewal threshold |
| Reporting | Structured objects and JSON export |
| Quality | Pester tests and GitHub Actions |

## Local Setup & Run Instructions

```powershell
pwsh -File ./run-local.ps1
Invoke-Pester -Path ./LicenseCompliance.Tests.ps1 -Output Detailed
```

Production deployment should connect approved Windows inventory sources, protect entitlement records, and integrate renewal workflows with procurement.

## System Documentation (Mermaid.js)

### System Architecture Diagram
```mermaid
flowchart LR
 Host[Windows host] --> Inventory[Software inventory]
 Inventory --> API[License console]
 API --> Entitlements[(Entitlement registry)]
 API --> Policy[Compliance policy]
 Policy --> Report[Compliance report]
 Policy --> Renewal[Renewal workflow]
```

### Entity-Relationship Diagram (ERD)
```mermaid
erDiagram
 PRODUCT ||--o{ INSTALLATION : appears_on
 PRODUCT ||--o{ ENTITLEMENT : covered_by
 PRODUCT { string name string vendor }
 INSTALLATION { int id string product string host }
 ENTITLEMENT { int id string product int quantity datetime renewal_date }
```

### Data Flow Diagram
```mermaid
flowchart TB
 Inventory[Installed software] --> Match[Match product records]
 Match --> Entitlement[Load entitlement]
 Entitlement --> Usage[Compare installed and entitled]
 Usage --> Renewal[Check renewal window]
 Renewal --> Report[Export compliance report]
```

### Use Case Diagram
```mermaid
flowchart LR
 Admin((IT administrator)) --> Inventory[Collect inventory]
 Procurement((Procurement manager)) --> Renewal[Review renewal due]
 Auditor((Auditor)) --> Report[Review compliance report]
 Owner((License owner)) --> Exception[Approve exception]
 Inventory --> Console[License console]
 Renewal --> Console
 Report --> Console
 Exception --> Console
```

### Sequence Diagram for the Core User Interaction Loop
```mermaid
sequenceDiagram
 participant H as Windows host
 participant I as Inventory collector
 participant L as License console
 participant P as Policy evaluator
 participant M as Procurement manager
 H->>I: Report installed software
 I->>L: Submit inventory record
 L->>P: Compare entitlement and renewal date
 P-->>L: Return compliance state
 L-->>M: Return renewal and overuse report
```

## Owner

Created and maintained by Kholipha Ahmmad Al-Amin.

Software Engineer and AI Specialist.

Founder and CEO of EquiSaaS BD.

Principal Consultant at AR IT Consultancy.

Full Stack Developer and SaaS Product Builder.

### Official links

- Portfolio: https://kholipha-ahmmad-al-amin.equisaas-bd.com/
- GitHub: https://github.com/kholipha-ahmmad-al-amin
- LinkedIn: https://www.linkedin.com/in/kholipha-ahmmad-al-amin
- X: https://x.com/al_amin5519
- Facebook: https://www.facebook.com/kholipha.ahmmad.al.amin
- Instagram: https://www.instagram.com/kholipha-ahmmad-al-amin

## Ownership

This project was created and is maintained by Kholipha Ahmmad Al-Amin.
