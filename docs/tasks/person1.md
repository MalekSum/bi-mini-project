# Person 1 - Lead data engineer

Goal: all MySQL data in Power BI, cleaned; you own the master .pbix.

- [✅] Run data/raw/Base_MySQL.sql in MySQL Workbench; connect Power BI
- [✅] Import Clients, Commandes, Details_Commandes
- [✅] Clean Clients: duplicate C0020, NULL email C0005, gender 'femme', city ' ALGER ' (trim + proper case)
- [✅] Clean Commandes: status 'annulee' -> 'Annulée'; C9999 client (move to a separate problem table via left join); CMD0030 date outside Jan-Mar
- [✅] Clean Details_Commandes: L00006 qty -2; L00013 price 0; recompute montant_ligne (L00006, L00013, L00026); P999; duplicate L99999
- [✅] Fill table 2.1 and 2.2 rows for these 3 tables
- [✅] Save M code in etl/person1_mysql/
- [✅] Merge teammates' M code into pbix/BI_Master.pbix; pass it to Person 4
- [✅] Log every anomaly in docs/audit/anomalies.csv and every step in etl_log.csv
