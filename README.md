# Dekache

> [Leer en Español](./README.es.md)

## Context & Origin

Dekache was developed as the final project for the **Software Quality and Systems Auditing** course through a collaboration between **Manuela Palacios** and **Julian Obregón**. The project idea came from **Mateo's** work experience at the Dekache fast-food stand, where the lack of automation was apparent. Orders, inventory, sales, and earnings were tracked manually on paper, leading to unreliable records, disorganization, and data loss.

To address these challenges, the project proposes a centralized operational system for managing sales, orders, and supplies.

## General Objective

Digitize the operations of a fast-food stand through a digital environment (**Jira**) to optimize order flow, ensure supplies are replenished with intuitive alerts, and provide clear visibility into profitability.

## Specific Objectives

- **Workflow:** Provide a visual board for real-time order tracking across four statuses: **To Do** (*Por hacer*), **In Progress** (*En proceso*), **Done** (*Finalizado*), and **Delivered** (*Entregado*).
- **Inventory Control:** Provide a tool with automated alerts when stock levels are low, helping users identify when supplies need replenishment.

## Tools, Documentation & Standards

- **Jira:** Project management and documentation, including the **Brand Manual**, **Test Cases**, **Test Plan**, and **Process Definition**.
- **Slack:** Establish the team's communication standard.
- **Figma:** Design and development of the solution mockups.

## Database Setup

Open `database/dekache_schema.sql` in SQL Server Management Studio (SSMS) and execute it to create the database and tables. The main script already includes the inventory schema update; `database/update_inventory_schema.sql` is retained in `database/` as a migration backup and does not need to be run separately.

To configure the Python application, copy `db_config.example.py` to `db_config.py` and set `server` to your local SQL Server instance. `db_config.py` is ignored by Git.

## Authors & Academic Context

- **Authors:** Mateo Corrales, Manuela Palacios, and Julian Obregón.
- **Course:** *Software Quality and Systems Auditing* — final project.
- **Repository:** Dekache.
