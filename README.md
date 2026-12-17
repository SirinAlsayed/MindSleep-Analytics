# MindSleep Analytics Project

## Project Description

This project analyzes the relationship between social media usage, sleep quality, and mental health.

The goal is to explore usage patterns and understand how social media usage is associated with sleep and behavioral indicators.

## Dataset

The project uses the Social Media and Mental Health dataset.

The dataset is prepared and cleaned before performing the analysis.

## Technologies Used

- Python
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQL
- SQLite
- Power BI

## Project Structure

```text
MindSleep-Analytics/
│
├── Data/
│   ├── smmh.csv
│   └── smmh_clean.csv
│
├── Notebooks/
│   ├── 01_data_cleaning.ipynb
│   ├── 02_eda.ipynb
│   └── 03_sql_analysis.ipynb
│
├── SQL/
│   ├── social_media.db
│   └── social_media_analysis.sql
│
├── Dashboard/
│   └── MindSleep_Dashboard.pbix
│
├── Report/
│   ├── Project_Report.pdf
│   └── Project_Presentation.pdf
│
├── Visualizations/
│   └── (Visualization images)
│
└── README.md
```

## How to Run the Project

The project was developed using Jupyter Notebook.

To run the project:

1. Make sure the original dataset is available in the `Data` folder.
2. Install the required Python libraries.
3. Open the notebooks using Jupyter Notebook or JupyterLab.
4. Run the notebooks in the following order:
   - Data Cleaning
   - Exploratory Data Analysis (EDA)
   - SQL Analysis
5. Open the Power BI file in the `Dashboard` folder to view the dashboard.

Install the required Python libraries:

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

## Analysis Included

The project includes the following analyses:

- Data cleaning and preprocessing
- Demographic analysis
- Daily social media usage analysis
- Social media platform distribution
- Sleep and mental health indicators analysis
- Behavioral indicators analysis
- Comparisons between social media usage groups
- SQL-based data analysis
- Interactive dashboard using Power BI

## Project Files

- **Report:** Includes the project report and presentation in PDF format.
- **Dashboard:** Contains the Power BI dashboard file.
- **SQL:** Contains the SQLite database and SQL query file.
- **Visualizations:** Contains the images generated during data analysis.

## Notes

- The notebooks should be run in the specified order.
- The cleaned dataset is generated during the data cleaning stage.
- The SQLite database is available in the `SQL` folder.
- The SQL queries used for analysis are also provided in the `SQL` folder.
- The Power BI dashboard can be opened using Power BI Desktop.
- Make sure the dataset and folder paths match those used in the notebooks.
