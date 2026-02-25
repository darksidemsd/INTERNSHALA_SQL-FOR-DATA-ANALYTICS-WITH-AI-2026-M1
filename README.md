# 🎬 Netflix Originals Data Analysis (MySQL Project)

## 📌 Project Overview

This project analyzes the **Netflix Originals dataset** using MySQL to extract meaningful insights about genres, IMDb ratings, runtime distribution, and content performance. It demonstrates practical SQL skills including joins, aggregation, filtering, ranking, and subqueries for real-world data analysis.

---

## 🎯 Objectives

* Import CSV datasets into MySQL
* Perform relational analysis using JOIN operations
* Calculate average IMDb scores by genre
* Identify top-rated and longest Netflix Originals
* Rank titles within each genre
* Extract insights using GROUP BY, HAVING, LIMIT, and window functions

---

## 🗂️ Dataset Information

### **1. Netflix_Originals.csv**

Contains:

* Title
* GenreID
* Runtime
* IMDb Score
* Language
* Premiere Date

### **2. Genre_Details.csv**

Contains:

* GenreID
* Genre Name

Both datasets are linked using **GenreID**.

---

## 🛠️ Tools & Technologies

* **Database:** MySQL Server 8.0
* **Interface:** MySQL Workbench
* **Data Format:** CSV
* **Output:** Excel files and screenshots
* **OS:** Windows

---

## 🧠 SQL Concepts Used

* SELECT, WHERE, ORDER BY, LIMIT
* INNER JOIN
* GROUP BY and HAVING
* Aggregate functions (AVG, COUNT)
* Subqueries
* Window function: `RANK()`

---

## 📊 Key Analyses Performed

1. Average IMDb score per genre
2. Genres with average score above 7.5
3. Titles sorted by IMDb rating
4. Top 10 longest Netflix Originals
5. Titles with their genres
6. Ranking titles within each genre
7. Titles above overall average IMDb score
8. Number of titles per genre
9. Genres with more than 5 highly rated titles
10. Top 3 genres by average IMDb score

---

## 📁 Project Structure

```
Netflix_Originals_SQL_Project/
│
├── 1_Database/
│   └── Netflix_Project_Final.sql
│
├── 2_Datasets/
│   ├── Netflix_Originals.csv
│   └── Genre_Details.csv
│
├── 3_Screenshots/
│
├── 4_Report/
│   └── Project_Report.docx
│
├── 5_Output_Results/
│   └── Exported_Query_Results.xlsx
│
└── README.md
```

---

## ▶️ How to Run the Project

1. Open **MySQL Workbench**
2. Create a database:

   ```sql
   CREATE DATABASE netflix_project;
   USE netflix_project;
   ```
3. Run the SQL script inside `Netflix_Project_Final.sql`
4. Import both CSV files into their respective tables
5. Execute queries to view results

---

## ✅ Outcome

The project successfully demonstrates how SQL can be used to analyze entertainment datasets and uncover insights related to genre popularity, rating trends, and content distribution.

---

## 🚀 Future Improvements

* Add visualization using Power BI/Tableau
* Include release year trend analysis
* Build automated reporting using stored procedures

---

## 👤 Author

**Sumit Dey Sarkar**
SQL & Data Analysis Project
