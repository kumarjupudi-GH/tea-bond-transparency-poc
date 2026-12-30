# TEA Bond Transparency Database — POC (RFO 701-26-015)

Proof-of-Concept package aligned with **Texas Education Code §45.114 (SB 843)** and TEA's pre-approved Microsoft enterprise stack (`.NET 10`, `SQL Server 2022`, `Azure Government / DIR DCS`).

## Repository Structure

- `src/tea_bond_transparency_poc.html` — Interactive POC web application (Public Portal, ESC Grid, District/Charter Survey with TEC §45.0031 warnings, Correction Workflow & Audit Trail, FAQ/Support).
- `database/01_schema_sql_server_2022.sql` — Normalized SQL Server 2022 DDL with Temporal Tables, Spatial geometry/geography support, and audit history.
- `database/02_seed_sample_data.sql` — Idempotent SQL seed script for sample LEAs, bond issuances, and election records.
- `data/sample_leas.json` — Mockup LEA registry (ISDs and Charter schools across ESC regions).
- `data/sample_bond_submissions.csv` — Sample bulk-upload template rows for District I&S / M&O and Charter FASRG bond filings.
- `data/sample_correction_audit.json` — Mockup change-request and approval audit trail.

## Quick Push to GitHub (Public Repo)

```bash
unzip tea-bond-transparency-poc.zip -d tea-bond-transparency-poc
cd tea-bond-transparency-poc
git init -b main
git add .
git commit -m "Initial commit: TEA RFO 701-26-015 Bond Transparency POC, SQL scripts, and sample data"
gh repo create kumarjupudi-GH/tea-bond-transparency-poc --public --source=. --remote=origin --push
```
