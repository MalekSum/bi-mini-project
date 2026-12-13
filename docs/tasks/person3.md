# Person 3 - JSON, Excel, TXT cleaning and reconciliations

Sources: Paiements.json, Interactions_Web.json, Objectifs_Commerciaux.xlsx (3 sheets), Logs_Transactions.txt

- [ ] Paiements: PAY_DUP, PAY_EXTRA (999999 on cancelled CMD0001), PAY0006 amount -1500, CMD9999, status 'success ', April/Dec dates; compare amounts to order totals
- [ ] Interactions_Web: 'ADD TO CART' -> add_to_cart; 'date_inconnue'; client C9999; null campaigns (label 'Unknown')
- [ ] Objectifs_Mensuels: duplicate row, 'M-04', null target M03 Jan, missing M06 Jan
- [ ] Remises: Accessoires 1.2 (120%) invalid; Commerciaux: M99, duplicated COM02
- [ ] Logs TXT: split on '|', trim, parse datetime (2026-02-31 invalid), duplicate line, 'success ', CMD9999
- [ ] Write section 2.3: reconciliations (orders-clients, payments-orders, logs-orders, targets-stores, deliveries-products/suppliers) with difficulty + solution
- [ ] Fill table 2.1 and 2.2 rows; save M code in etl/person3_json_excel_txt/; log in docs/audit/
