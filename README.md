# NorthEastNinjas — Relational Database Design (Oracle)

A clean, portfolio-ready version of a university class project showcasing
end‑to‑end relational database design: conceptual modelling, logical schema,
data dictionary choices, DDL, seed data, and sample queries.

> **Stack:** Oracle 11g/12c/19c SQL (portable SQL where possible)

## Contents
- `er_diagram.png` – ER-style relationship diagram
- `schema.sql` – DDL with keys, FKs, checks, indexes
- `seed.sql` – Sample data (10 rows per table where applicable)
- `queries.sql` – Example queries (incl. relational‑algebra intent notes)
- `LICENSE` – MIT
- `.gitignore` – common ignores

## Scenario
NorthEastNinjas is a security services firm. The database tracks **employees**,
**clients**, **sites**, monthly **master calendars**, **assignments**, **staff
availability**, **security arrangements** for sites, and **payments/invoices**.

## Entities & Highlights
- **EMPLOYEE**(employeeId, ... , managerId, isManager)
- **CLIENT**(clientId, ...)
- **SITE**(siteId, clientId, managerId, ...)
- **MASTERCALENDAR**(masterCalendarId, siteId, managerId, startDate, endDate)
- **ASSIGNMENT**(assignmentId, typeOfSecurity, masterCalendarId, siteId, employeeId)
- **AVAILABILITY**(availabilityId, employeeId, month, year, weekdayHours, weekendHours)
- **SECURITYARRANGEMENT**(securityArrangementId, siteId, employeeId, masterCalendarId, startDate, endDate, totalHours, ratePerHour)
- **PAYMENT**(paymentId, clientId, amountPaid, balance, paymentDate, paymentMethod, contingency, tax)
- **INVOICE**(invoiceId, clientId, siteId, totalAmount, balance, paymentId)

**Design choices**:
- Naming: CamelCase for identifiers; singular table names.
- IDs are short `VARCHAR2` codes (e.g. `E01`, `C01`, `S01`) for readability.
- Constraints enforce integrity (PKs, FKs, CHECKs), incl. date windows.
- Simple `isManager` flag (`'Y'/'N'`).

## How to Run (Oracle)
1. Create a user/schema and connect.
2. Run `schema.sql` to create objects.
3. Run `seed.sql` to insert sample data.
4. Run `queries.sql` to reproduce examples.

```sql
-- Example (SQL*Plus / SQLcl):
@schema.sql
@seed.sql
@queries.sql
```

## Sample Outputs
`queries.sql` includes:
- **Q1** Clients + sites + security arrangements in **Newcastle** between **2023-01-01** and **2023-03-31**
- **Q2** Client(s) contributing the **highest total paid** in **2023**

## Notes
- All personal/student identifiers removed.
- Sample names, emails, phones are fictitious.
- This repo is for learning/portfolio demonstration and not production use.

---

If you use or adapt this design, credit is appreciated. Pull requests welcome!