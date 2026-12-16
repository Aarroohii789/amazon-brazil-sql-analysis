# Amazon Brazil SQL Analysis

A SQL portfolio project analysing Amazon Brazil's e-commerce order database to answer real business questions for operations, finance, CRM, CX, merchandising, and logistics teams.

## Business context

Amazon Brazil is scaling rapidly in Latin America's largest e-commerce market. The operations and strategy team needs a clearer picture of platform performance: which customers drive revenue, which sellers deliver, which product categories are growing, and where fulfillment is breaking down.

As a Data Analyst, I used SQL to turn raw transactional data (customers, sellers, products, orders, payments, and reviews) into decision-ready insights.

## Dataset

- `amazon.sql` (dataset provided in the assignment; not included in this repo unless added)
- `amazon_data_dictionary.txt` (data dictionary provided in the assignment)

## Business questions solved (14)

| # | Question | Business use |
|---|---|---|
| Q1 | Total number of orders fulfilled by each seller state | Fulfillment center investment planning |
| Q2 | Cumulative revenue by product category over time | Flash sale / campaign timing |
| Q3 | Most used payment method + average order value by payment type | Payment provider negotiation |
| Q4 | Highest-spending customer across all orders | Premium loyalty onboarding |
| Q5 | Average review score for each product category | Category-level CX intervention |
| Q6 | Orders per customer broken down by customer state | State-level marketing campaigns |
| Q7 | Sellers registered but never fulfilled a single order | Dormant seller re-engagement |
| Q8 | Top 5 product categories by total revenue | Merchandising/promo budget allocation |
| Q9 | Median delivery time (days) from order placement to delivery | Logistics performance (robust to outliers) |
| Q10 | Products that have never been ordered | Dead listing cleanup |
| Q11 | Sellers who fulfilled more orders than the average seller | "Top Seller" badge eligibility |
| Q12 | Brazilian states with highest average review score for delivered orders | Last-mile/CX improvement by state |
| Q13 | Customers who placed orders but never left a review | Review reminder targeting |
| Q14 | Month with the highest number of orders placed | Demand forecasting / staffing |

Full question context: [`docs/business-questions.md`](docs/business-questions.md)

## SQL skills demonstrated

- Aggregations (`COUNT`, `SUM`, `AVG`) and `GROUP BY`
- Multi-table `JOIN`s across orders, customers, sellers, products, payments, and reviews
- Cumulative/running totals with window functions
- Median calculation (robust delivery-time metric)
- Subqueries / CTEs for above-average comparisons
- Anti-joins to find dormant sellers, never-ordered products, and non-reviewing customers
- Date extraction for monthly demand analysis
- Business-oriented analytical thinking

## Repository contents

```text
.
├── reports/
│   └── Amazon-Brazil-SQL-Analysis.pdf    # Submitted project (queries + outputs)
├── sql/
│   └── analysis_queries.sql              # SQL solutions (add/replace with your final queries)
├── docs/
│   └── business-questions.md             # Full business context for each question
├── README.md
├── LICENSE
└── .gitignore
```

## Report

The submitted project report (SQL queries and outputs) is available here:  
[`reports/Amazon-Brazil-SQL-Analysis.pdf`](reports/Amazon-Brazil-SQL-Analysis.pdf)

## How to use

1. Load the Amazon Brazil dataset into your SQL database (MySQL/PostgreSQL compatible with minor syntax changes).
2. Run queries from [`sql/analysis_queries.sql`](sql/analysis_queries.sql).
3. Compare with the outputs in the PDF report.

## Author

**Arohi Sharma**  
Data Analyst
