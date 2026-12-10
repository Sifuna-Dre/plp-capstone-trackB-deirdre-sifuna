
# PesaPap Growth Analytics

**Track:** B — Fintech and Mobile Money  
**Author:** Deirdre Sifuna  
**Stakeholder:** Head of Growth  
**Analysis period:** January–June 2026  
**Currency:** Kenyan Shillings (KES)

## 1. Business Problem

The project investigates how a mobile-money platform can improve
customer activation, transaction engagement and conversion.

The analysis examines user registrations, post-signup transactions,
product performance, county performance, acquisition channels
and an A/B experiment.

The data is synthetic and does not represent actual PesaPap
customers or business performance.

## 2. Key Findings

- 3,000 registered users were represented in the dataset.
- 2,716 users completed at least one valid post-signup
  transaction, an activation rate of 90.53%.
- 8,263 valid transactions generated KES 10,956,778.
- Average transaction value was KES 1,326.00.
- Send Money was the highest-value product, generating
  KES 3,823,065.
- Mombasa led county transaction value,
  generating KES 2,443,557.
- Group B achieved a 13.81% conversion rate compared with
  10.46% for Group A.
- The experiment's relative lift was 31.96%,
  with p-value 0.005168.

## 3. Recommendations

1. Pilot the Group B experience through a controlled rollout.
2. Investigate the drivers of Mombasa's leading transaction value.
3. Strengthen Search acquisition while tracking acquisition costs.
4. Promote Send Money and cross-sell other products.
5. Encourage repeat transactions among one-time and occasional users.
6. Monitor activation, retention, transaction frequency and value.

## 4. Tools and Technologies

- Python
- Pandas and NumPy
- Matplotlib
- SciPy and Statsmodels
- SQLite and SQL
- Excel
- Google Colab

## 5. Repository Structure

```text
plp-capstone-trackB-deirdre-sifuna/
├── data/
│   ├── raw/
│   ├── processed/
│   ├── generate_data.py
│   └── README.md
├── src/
│   └── cleaning.py
├── notebooks/
├── sql/
│   └── queries.sql
├── figures/
├── reports/
│   ├── executive_summary.md
│   ├── executive_summary.pdf
│   ├── stakeholder_summary.xlsx
│   ├── dashboard.png
│   ├── slides.pdf
│   └── cleaning_log.csv
├── requirements.txt
└── README.md
```

The `notebooks/` directory contains the three ordered notebooks:
`01_cleaning.ipynb`, `02_eda.ipynb` and `03_analysis.ipynb`.

## 5.1 Direct Links to Key Artifacts
To ensure easy access for reviewers, here are direct links to the core deliverables:
- [Cleaning Pipeline Source Code (`src/cleaning.py`)](./src/cleaning.py)
- [All SQL Queries (`sql/queries.sql`)](./sql/queries.sql)
- [Executive Summary PDF (`reports/executive_summary.pdf`)](./reports/executive_summary.pdf)
- [Stakeholder Excel Workbook (`reports/stakeholder_summary.xlsx`)](./reports/stakeholder_summary.xlsx)
- [Presentation Slides (`reports/slides.pdf`)](./reports/slides.pdf)
- [Static Dashboard PNG (`reports/dashboard.png`)](./reports/dashboard.png)
- **[Live Looker Studio Dashboard](https://datastudio.google.com/reporting/c62adf5d-ebb8-4a3d-9674-9bf14298eeab)**

## 6. How to Run

Clone the repository:

```bash
git clone https://github.com/Sifuna-Dre/plp-capstone-trackB-deirdre-sifuna.git
cd plp-capstone-trackB-deirdre-sifuna
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Generate the synthetic source datasets by running:

```bash
python data/generate_data.py
```

Run the notebooks in order:
1. `notebooks/01_cleaning.ipynb`
2. `notebooks/02_eda.ipynb`
3. `notebooks/03_analysis.ipynb`

The cleaning module is available at `src/cleaning.py`.
The SQL queries are in `sql/queries.sql`.

## 7. Dashboard and Reports

- Static dashboard: `reports/dashboard.png`
- Executive summary: `reports/executive_summary.pdf`
- Editable executive summary: `reports/executive_summary.md`
- Stakeholder workbook: `reports/stakeholder_summary.xlsx`
- Presentation: `reports/slides.pdf`

**Live dashboard:** [Open PesaPap Growth Analytics Dashboard](https://datastudio.google.com/reporting/c62adf5d-ebb8-4a3d-9674-9bf14298eeab)

## 8. Limitations

- All data is synthetic.
- The period covers January–June 2026.
- June data coverage should be checked before interpreting
  the apparent decline from May.
- Acquisition costs, churn and customer profitability
  were not supplied.
- The A/B experiment requires operational validation
  before a real-world rollout.

## 9. Author

**Deirdre Sifuna**  
GitHub: https://github.com/Sifuna-Dre

## Demo Day Presentation
[Watch the 10-minute Capstone Presentation on Tella](https://www.tella.com/video/pesapap-growth-analytics-b910f31i)
