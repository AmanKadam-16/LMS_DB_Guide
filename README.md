# Database Backup Restore Guide
#### `Download this Repo as zip then open (unzipped) in vscode`
```
https://github.com/AmanKadam-16/LMS_DB_Guide
```
`Now follow below steps:`
This guide will help you restore the **Neon DB backup** into your local PostgreSQL database.  

---
`*`**Note. Uninstall `PostgreSQL 16` if installed previously.**
## 1. Install PostgreSQL 17

Download and install PostgreSQL version **17** (make sure `psql` is available in your PATH):  
👉 [PostgreSQL 17 Windows Installer](https://www.enterprisedb.com/downloads/postgres-postgresql-downloads)

---

## 2. Verify Installation

Open **Command Prompt** or **PowerShell** and check the PostgreSQL version:

```sh
psql --version
````

Expected output (example):

```
psql (PostgreSQL) 17.x
```

---

## 3. Create a New Database

Run the following command to create a new database named **lms\_db**:

```sh
psql -U postgres -c "CREATE DATABASE lms_db;"
```

> **Note**: If prompted, enter your PostgreSQL password for the `postgres` user.

---

## 4. Restore Backup into the Database

Run the following command to restore the backup (`neon_backup.sql`) into the newly created database:

```sh
psql -U postgres -d lms_db -f neon_backup.sql
```

---

## 5. Verify the Restored Data

After restoration, connect to the database:

```sh
psql -U postgres -d lms_db
```

Then run the following checks:

* List all tables:

  ```sql
  \dt
  ```

* View first 10 records from a table (replace `your_table_name`):

  ```sql
  SELECT * FROM your_table_name LIMIT 10;
  ```

* Exit from `psql`:

  ```sql
  \q
  ```

---
### Now lms_db is installed locally.
`Now navigate to the LMS Project and make sure in **.env** file withing DATABASE_URL the database name is lms_db`