# 🔍 Exploratory Data Analysis w/ SQL: Data Engineer Job Postings

I'm looking to move on from traditional analyst roles and specialise in data engineering. To plan my learning path, I need to know which skills recruiters ask for in real job postings, so I analysed a dataset of recent postings with **SQL**.

This project shows that I can write SQL against a star schema (joins, temp tables, aggregation, median-based salary analysis) and turn the results into actionable decisions about what to learn next.

---

## 🧾 Executive Summary (For Hiring Managers)

- ✅ **Project scope:** I studied three questions about data engineer job postings: which skills are **most in demand**, which are **best paid**, and which **best balance demand and compensation**.
- ✅ **Data modelling:** Used **multi-table joins** across fact and dimension tables to develop insights.
- ✅ **Analytics:** Used **temporary tables, aggregations, filtering and sorting** to answer each question.
- ✅ **Outcomes:** SQL and Python are the baseline, with Python scoring highest overall. Spark and Kafka are the next best returns on study time, one cloud platform (Azure or AWS) is enough, and Kubernetes and Docker carry the highest median salaries.

If you only have a minute, review these:

1. [`01_top_demand_skills.sql`](./01_top_demand_skills.sql): the 10 most requested skills
2. [`02_highest_paying_skills.sql`](./02_highest_paying_skills.sql): median salary per skill
3. [`03_optimal_skills.sql`](./03_optimal_skills.sql): a score combining demand and salary

---

## 🧩 Problem & Context

I needed to know three things so I could shape my learning path around evidence instead of guesswork:

- 📈 **Most in-demand:** *Which skills do employers ask for most?*
- 💰 **Highest paid:** *Which skills pay the most?*
- ⚖️ **Best trade-off:** *Which skills balance demand and salary?*

This project analyses a **data warehouse** built using a **star schema** design:

![alt text](image.png)

- **Fact Table:** `job_postings_fact`, the central table containing the job posting details
- **Dimension Tables:**
    - `company_dim`: company information linked to job postings
    - `skills_dim`: skills catalogue with skill names and types
- **Bridge Table:** `skills_job_dim`, which resolves the many-to-many relationship between job postings and skills

Querying across these tables gave me actionable insights about the best tech stack to shape my data engineering learning path.

---

## 🧰 Tech Stack

- 🦆 **Query Engine:** DuckDB
- 🧠 **Language:** SQL
- 🗂️ **Data Model:** Star schema
- 💻 **Development:** VS Code and the terminal
- 🔧 **Version Control:** Git and GitHub

---

## 📁 Repository Structure

```text
1_EDA/
├── 01_top_demand_skills.sql       # Builds the DE_job_postings temp table, ranks the 10 most requested skills
├── 02_highest_paying_skills.sql   # Median salary and posting count per skill, top 25 by salary
├── 03_optimal_skills.sql          # Demand-weighted salary score
└── README.md                      # You are here
```

---

## 📊 Analysis Overview

### Query Structure

1. [**Top Demanded Skills**](./01_top_demand_skills.sql): the 10 most in-demand skills for data engineer roles
2. [**Highest Paying Skills**](./02_highest_paying_skills.sql): the 25 highest-paying skills by median salary
3. [**Optimal Skills**](./03_optimal_skills.sql): a score combining the natural log of demand with median salary

### Key Insights

#### 1. What do employers ask for most?

Top 10 skills by number of distinct postings:

| Skill | Postings | Share of postings |
| --- | --- | --- |
| sql | 65,053 | 73.3% |
| python | 60,690 | 68.4% |
| azure | 34,005 | 38.3% |
| aws | 33,107 | 37.3% |
| spark | 27,805 | 31.3% |
| java | 17,863 | 20.1% |
| airflow | 15,426 | 17.4% |
| snowflake | 15,259 | 17.2% |
| databricks | 14,920 | 16.8% |
| scala | 14,628 | 16.5% |

- 🧱 SQL and Python are fundamental, each appearing in over two thirds of postings.
- ☁️ Cloud platforms come next: Azure and AWS each sit at around a third of postings.
- 📉 Below that the curve flattens, with no clear hierarchy of demand between Spark, Java, Airflow and the rest.
- 🏢 Data warehousing is a theme, with Snowflake and Databricks both in the top 10.

#### 2. What pays the most?

Median annual salary per skill, limited to skills with more than 100 salaried postings. Postings without a salary are excluded, so counts here are much smaller than in the demand table. Top 10 of 25:

| Skill | Median salary | Salaried postings |
| --- | --- | --- |
| kubernetes | 147,500 | 219 |
| javascript | 147,500 | 161 |
| linux | 144,482 | 185 |
| docker | 142,500 | 219 |
| kafka | 137,500 | 432 |
| go | 135,000 | 195 |
| airflow | 130,000 | 327 |
| spark | 127,500 | 668 |
| flow | 125,075 | 252 |
| terraform | 125,000 | 104 |

- 🐳 Containerisation skills (Kubernetes, Docker) command the highest median salaries among data engineering specific skills.
- 🐧 Engineers who can also write JavaScript and work in Linux may have a salary advantage.
- 📊 Beyond those, no skill stands out: the rest of the top 25 sits between 119,525 and 125,075, and SQL does not appear at all.

#### 3. Which skills balance demand and salary?

To combine the two, I scored each skill as median salary multiplied by the natural log of its posting count (in millions). The log stops the very high counts for SQL and Python from swamping salary. Top 10:

| Skill | Median salary | Postings | Score |
| --- | --- | --- | --- |
| python | 123,500 | 60,690 | 1.36 |
| kafka | 137,500 | 14,330 | 1.32 |
| kubernetes | 147,500 | 7,141 | 1.31 |
| spark | 127,500 | 27,805 | 1.30 |
| sql | 117,500 | 65,053 | 1.30 |
| docker | 142,500 | 7,881 | 1.28 |
| aws | 120,000 | 33,107 | 1.25 |
| azure | 120,000 | 34,005 | 1.25 |
| airflow | 130,000 | 15,426 | 1.25 |
| linux | 144,482 | 4,775 | 1.22 |

- 🐍 Python scores highest, so it is the most optimal single skill.
- 🌊 Kafka has no competing tool for real-time streaming, and it ranks second.
- 🔥 Spark leads data processing and clearly outperforms its nearest competitor, Hadoop (1.20).
- 🟨 JavaScript has one of the highest salaries (147,500) but only 2,493 postings, so it scores 1.15 and is not worth prioritising.
- 📦 Kubernetes scores slightly above Docker for containerisation.
- ⚖️ AWS and Azure score the same (1.25), as do Databricks and Snowflake (1.19 and 1.18), so learning either of each pair is fine.
- 🔀 Git is the only version control tool in the list.

### Actionable Insights

1. Treat SQL and Python as the entry requirement. Python is the top-scoring skill and SQL the most requested, so the priority is depth (data modelling, pipelines, testing) rather than breadth.
2. Learn Spark next. It is the clear leader for data processing, fifth for demand, and pays 127,500.
3. Add Kafka for streaming. It has no real competitor, scores second overall and pays 137,500 on a sample of 432 salaried postings.
4. Pick one cloud platform. Azure and AWS are level on demand, salary and score, so the choice can follow my target employers.
5. Learn Kubernetes or Docker as a differentiator. Both pay well above the Python median, and Kubernetes scores slightly higher.
6. Treat Airflow, Snowflake and Databricks as later additions. All three have solid demand, but none pays notably more than the core stack.
7. Skip JavaScript as a priority despite its salary, because demand is too low.

### Limitations and Next Steps

- Salary is only available for a subset of postings, and the infrastructure skills at the top of the salary table have roughly 100 to 220 postings each, so those medians can move with a small number of listings.
- In the score table, posting counts cover all postings while the median salary uses only salaried ones.
- The score is my own metric, so the exact ranks matter less than the groupings. The skill "flow" is ambiguous and I have not checked what it matches.

---

## 💻 SQL Skills Demonstrated

### Query Design & Optimisation

- **Complex Joins:** joining a fact table to a dimension through a bridge table (`INNER JOIN` across three tables of a star schema)
- **Temporary Tables:** `CREATE TEMP TABLE ... AS` to avoid repeating joins
- **Filtering:** case-insensitive matching with `LOWER()`
- **Sorting & Limiting:** `ORDER BY` and `LIMIT` to surface top results

### Data Analysis Techniques

- **Grouping:** `GROUP BY` with `COUNT(DISTINCT ...)` to count postings per skill
- **Statistical Aggregates:** `MEDIAN` to reduce the effect of salary outliers
- **Calculated Metrics:** a demand-weighted score using `LN()`
- **HAVING Clause:** dropping skills with too few postings to trust
- **Type Casting & Rounding:** `ROUND` and `::INT`
- **Documentation:** each query has its question, purpose and approach in header comments
