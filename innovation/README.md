

# HarvestGuard Power BI Innovation

## 1. Overview

HarvestGuard uses Microsoft Power BI as its analytics dashboard to visualize post-harvest losses recorded in the Oracle database.

The dashboard helps users understand how agricultural products are lost across different value-chain stages, crops and districts in Rwanda.

## 2. Innovation Objective

The objective of this innovation is to make HarvestGuard data easier to understand and analyze through interactive visualizations.

Instead of relying only on SQL queries, users can explore loss information using charts, tables and filters.

## 3. Technology Used

- **Database:** Oracle Database 21c
- **Database Schema:** HG_DEBORAH_ADMIN
- **Analytics Tool:** Microsoft Power BI Desktop
- **Connection Method:** Oracle Database connector
- **Storage Mode:** Import

## 4. Database Connection

Power BI connects to the HarvestGuard Oracle Pluggable Database (PDB).

The connection uses the following details:

- **Server:** localhost:1521
- **Service Name:** mon_20252sen361_deborah_hg_db
- **Database User:** HG_DEBORAH_ADMIN

The database password is kept private and is not included in this repository.

## 5. Dashboard Features

The HarvestGuard dashboard provides the following visualizations:

1. Total post-harvest loss by value-chain stage.
2. Total post-harvest loss by district.
3. Total post-harvest loss by crop.
4. Post-harvest loss percentage by district.
5. Batch-level post-harvest loss records.

The dashboard also provides interactive filters for:

- District
- Crop
- Loss stage

These filters allow users to explore the information according to their selected categories.

## 6. Data Source

The dashboard uses the Oracle view:

`VW_HG_ANALYTICS_DETAIL

This view combines loss records with farmer, crop, district and loss-stage information.

The dashboard also uses:

`VW_HG_LOSS_SUMMARY

This view provides summarized loss information by value-chain stage.

## 7. How to Run the Dashboard

1. Install Microsoft Power BI Desktop.
2. Open `HarvestGuard_Dashboard.pbix`.
3. Ensure that the Oracle Database 21c service is running.
4. Connect to the HarvestGuard PDB using the Oracle Database connector if prompted.
5. Enter the database credentials securely.
6. Refresh the data when necessary.
7. Use the charts and interactive filters to explore post-harvest losses.

## 8. Business Value

The dashboard helps users identify:

- Districts with significant reported post-harvest losses.
- Crops experiencing reported losses.
- Value-chain stages where losses occur.
- Individual farmer-crop loss records.

This information can support agricultural decision-making and help identify areas that may require improved post-harvest management.

## 9. Security

The dashboard reads analytical information from the Oracle database.

Business rules and database restrictions remain enforced within Oracle through PL/SQL procedures and triggers. Power BI does not replace or bypass these database rules.

Database credentials must remain confidential and must never be committed to GitHub.

## 10. Screenshot

<img width="499" height="308" alt="Dashboard" src="https://github.com/user-attachments/assets/aad81dc0-3edf-4af4-81b4-541084f82c2a" />

<img width="890" height="310" alt="working on dashboard " src="https://github.com/user-attachments/assets/5654e4de-a00a-49d4-b036-640dd1adf130" />
<img width="425" height="207" alt="distict and crop name" src="https://github.com/user-attachments/assets/d52a584e-a1bd-4879-ab4f-13c1c8569d0b" />

## 11. Future Improvements

Future improvements may include:

- Validated loss-percentage calculations.
- High-loss batch alerts based on approved business thresholds.
- Additional seasonal analysis.
- More detailed trend analysis across districts and crops.
<img width="727" height="1003" alt="data_pipeline drawio" src="https://github.com/user-attachments/assets/bfc3b56f-d149-49b5-b29b-799edb399a6a" />

