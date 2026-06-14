# 🏏 IPL Performance Analytics Dashboard

A end-to-end Data Analytics project on Indian Premier League (IPL) data from 2008 to 2020, featuring Python-based EDA, MySQL queries, and an interactive Power BI dashboard.

---

## 📁 Project Structure

```
IPL-Analysis/
│
├── ipl_analysis.ipynb       # Main Jupyter Notebook (EDA + SQL)
├── matches.csv              # Raw match-level data
├── deliveries.csv           # Raw ball-by-ball data
├── matches_clean.csv        # Cleaned matches data
├── deliveries_clean.csv     # Cleaned deliveries data
├── IPL_Dashboard.pbix       # Power BI Dashboard file
└── README.md
```

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| Python | Data cleaning & EDA |
| Pandas | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| MySQL | Data storage & SQL analysis |
| SQLAlchemy | Python-MySQL connection |
| Power BI | Interactive dashboard |

---

## 📊 Dataset

- **Source:** [Kaggle — IPL Complete Dataset 2008–2020](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)
- `matches.csv` — 1,095 matches, 20 columns
- `deliveries.csv` — 2,60,920 deliveries, 17 columns

---

## 🔍 EDA — Python Charts

1. Season-wise Total Matches
2. Top 10 Run Scorers
3. Top 10 Wicket Takers
4. Toss Decision Impact (Pie Chart)
5. Top 10 Venues by Matches Hosted
6. Team-wise Win Count

---

## 🗄️ SQL Analysis (MySQL)

1. Toss Winner vs Match Winner comparison
2. Most Player of the Match awards
3. Season-wise highest run scorer
4. MI vs CSK Head-to-Head record
5. Top 10 highest win margins (by runs)
6. Most matches hosted by city

---

## 📈 Power BI Dashboard

**KPI Cards:**
- Total Matches: 1,095
- Total Runs: 330K+
- Total Wickets: 13K+

**Visuals:**
- Season-wise matches bar chart
- Top 10 run scorers
- Team-wise wins
- Toss decision pie chart
- Most matches by venue

---

## 💡 Key Insights

- **V Kohli** is the all-time top run scorer with 8,014 runs
- **AB de Villiers** won the most Player of the Match awards (25)
- Toss impact is nearly 50-50 — winning the toss doesn't guarantee a win
- **Mumbai Indians** are the most successful team in IPL history
- **V Kohli's 2016 season** (998 runs) remains the highest individual season tally

---

## ⚠️ Data Notes

- Venue names are not fully standardized in the dataset (e.g., "Wankhede Stadium" vs "Wankhede Stadium, Mumbai")
- City column had 51 null values — filled with "Unknown" during cleaning
- Team names changed over seasons (e.g., Delhi Daredevils → Delhi Capitals) — handled via mapping

---

## 👤 Author

**Sumit Thakur**  
[GitHub](https://github.com/Sumit-Thakur10)
