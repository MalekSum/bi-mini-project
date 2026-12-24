# How to open and refresh `travail_final.pbix`

## Just viewing the report

Install **Power BI Desktop** (Windows) and open `travail_final.pbix`. The data is saved inside the file, so the dashboard, the OLAP page, the model and the measures work without any other setup.

Follow the steps below only if you want to **refresh the data** or **edit the queries** in Power Query.

## Setup for refreshing

### 1. Get the raw files

Clone or download the repository. The source files are in `data/raw/`. Do not rename them.

```bash
git clone https://github.com/MalekSum/bi-mini-project.git
```

### 2. Create the database

1. Start MySQL. With XAMPP, click **Start** next to **MySQL**.
2. Run `data/raw/Base_MySQL.sql` in MySQL Workbench, or in phpMyAdmin with the **Import** tab.
3. Check that the database is named `mini_bi` and has 3 tables:

| Table | Rows |
|---|--:|
| `clients` | 101 |
| `commandes` | 250 |
| `details_commandes` | 504 |

Power BI connects to `localhost`, database `mini_bi`.

### 3. Install the MySQL driver

Power BI needs **MySQL Connector/NET** to read MySQL or MariaDB.

1. Close Power BI.
2. Uninstall any other version of MySQL Connector/NET. Power BI may not detect the recent 9.x versions.
3. Install **MySQL Connector/NET 8.0.28** from the MySQL archives: https://downloads.mysql.com/archives/c-net/
4. Restart the computer.

### 4. Change the path in `RawFolder`

`RawFolder` is the folder that holds the CSV, JSON, Excel, XML and TXT files. It must be your own path.

1. Open `travail_final.pbix`.
2. **Home > Transform data (arrow) > Edit parameters**.
3. In `RawFolder`, enter the full path of your `data\raw\` folder. **Keep the final `\`.**

```
C:\your\path\bi-mini-project\data\raw\
```

4. Click **OK**, then **Apply changes**.

### 5. Sign in and refresh

1. Click **Home > Refresh**.
2. If Power BI asks for a sign-in, open the **Database** tab (not Windows) and enter your own MySQL user and password. The XAMPP default is `root` with an empty password.
3. If it asks about encryption, accept the unencrypted connection: the database is on your own computer.
4. If it asks for **privacy levels**, choose **Organizational** for both `c:\` and `localhost`.

## Check the result

With no filter selected, the page `Final Tableau de bord` must show:

| CA brut | CA net | Commandes valides | Quantité vendue | Panier moyen | Taux de réalisation |
|--:|--:|--:|--:|--:|--:|
| 16.78M | 14.76M | 82 | 490 | 180.01K | 56.6% |

Only orders with the status `Payée` are counted.

Main tables:

| Table | Rows |
|---|--:|
| `Clean_Clients` | 100 |
| `Clean_Commandes` | 249 |
| `Clean_Details` | 502 |
| `Clean_Mouvements_Stock` | 250 |
| `Clean_Paiements` | 217 |
| `Fact_Ventes` | 498 |
| `Fact_Objectifs` | 24 |

## Common errors

| Message | Solution |
|---|---|
| `unable to find a database provider with invariant name 'MySql.Data.MySqlClient'` | The driver is missing or not detected: redo step 3 |
| `Could not find file` or `Could not find a part of the path` | Wrong path in `RawFolder`, or the final `\` is missing: redo step 4 |
| `Unable to connect to any of the specified MySQL hosts` | MySQL is not running: start it |
| `Access denied for user` | Wrong MySQL user or password: **File > Options and settings > Data source settings > Edit permissions** |
| `Object cannot be cast from DBNull to other types` | Known problem between Connector/NET and recent MariaDB versions: use MySQL Server instead |
| `Formula.Firewall` | Set both privacy levels to **Organizational** (step 5) |

## Working on the file

Two `.pbix` files cannot be merged: only one person should edit `travail_final.pbix` at a time.
