# Amazon Brazil SQL Analysis

SQL project analysing Amazon Brazil's e-commerce database to answer 14 business questions for operations, finance, CRM, CX, merchandising, and logistics teams.

## Business questions (14)

| # | Question | Business use |
|---|---|---|
| Q1 | Total orders fulfilled by each seller state | Fulfillment center planning |
| Q2 | Cumulative revenue by product category over time | Flash sale / campaign timing |
| Q3 | Most used payment method + average order value by type | Payment provider negotiation |
| Q4 | Highest-spending customer across all orders | Premium loyalty onboarding |
| Q5 | Average review score for each product category | Category-level CX intervention |
| Q6 | Orders per customer broken down by customer state | State-level marketing |
| Q7 | Sellers registered but never fulfilled a single order | Dormant seller re-engagement |
| Q8 | Top 5 product categories by total revenue | Merchandising/promo budget |
| Q9 | Median delivery time (days) from placement to delivery | Logistics performance |
| Q10 | Products that have never been ordered | Dead listing cleanup |
| Q11 | Sellers who fulfilled more orders than the average seller | Top Seller eligibility |
| Q12 | States with highest average review score for delivered orders | Last-mile/CX improvement |
| Q13 | Customers who placed orders but never left a review | Review reminder targeting |
| Q14 | Month with the highest number of orders placed | Demand forecasting / staffing |

## SQL skills

- `JOIN`s, `GROUP BY`, aggregations
- CTEs and subqueries
- Window functions (running totals)
- Median calculation
- Anti-joins (dormant sellers, never-ordered products, non-reviewers)
- Date extraction for trend analysis

## Files

- SQL: [`sql/analysis_queries.sql`](sql/analysis_queries.sql)
- Report (queries + outputs): [`reports/Amazon-Brazil-SQL-Analysis.pdf`](reports/Amazon-Brazil-SQL-Analysis.pdf)
- Full question context: [`docs/business-questions.md`](docs/business-questions.md)

## How to use

1. Load the Amazon Brazil dataset into your SQL database.
2. Run queries from `sql/analysis_queries.sql` (adjust table/column names if your schema differs).

## Author

**Arohi Sharma**
