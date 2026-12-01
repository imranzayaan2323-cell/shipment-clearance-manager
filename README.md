# Shipment Clearance Manager — GitHub Starter

This starter includes the browser prototype and a suggested path to a multi-user cloud app.

## Preview locally
1. Extract this folder.
2. Open `index.html` in Chrome or Edge.
3. The prototype stores data in browser local storage. Use Export Excel for backups.

## Deploy prototype with GitHub Pages
1. Create a GitHub repository (suggested name: `shipment-clearance-manager`).
2. Upload `index.html` and this README to the repository root.
3. Repository Settings → Pages → Build and deployment → Deploy from a branch.
4. Select `main`, folder `/ (root)`, then Save.

## Cloud upgrade plan (not yet connected)
Use Supabase for authentication and persistent database storage, and Vercel or GitHub Pages for hosting. Before using this for business records, replace browser-only storage with database operations and implement authenticated access, audit logging, backups, and validation.

Suggested initial database tables:
- `suppliers`: id, name, clearing_rate, created_at
- `shipments`: id, ign, shipment_date, supplier_id, invoice_number, shipment_type, value_kwd, value_fc, charge_items (JSON), total_charges_kwd, cost_percent, created_by, created_at, updated_at

Do not put Supabase service-role keys, passwords, or other secrets in frontend files or public GitHub repositories. Enable row-level security (RLS) and test policies before storing confidential company data.

## Prototype caveats
- No authentication or cloud sync yet.
- Browser local storage is not a secure business database and may be lost if browser data is cleared.
- Excel import/export uses a SheetJS CDN, so an internet connection is required.
