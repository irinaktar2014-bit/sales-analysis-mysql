# Retail Sales & Profit Analysis (MySQL)

SQL analysis of the Sample Superstore retail dataset (about 10,000 order lines from a US
retailer). It looks at where the business makes and loses money, by region, state and product
category, and at how discounts affect profit.

## Business questions

1. Which regions and states generate the most sales and profit?
2. Which product categories are the most and least profitable?
3. How many orders lose money?
4. How do discount levels affect profit?

## Dataset

[Sample Superstore](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final) (Kaggle).
Download the CSV and import it into MySQL as a table named `samplesuperstore`.

Main fields: order details, customer segment, category and sub-category, region and state,
sales, quantity, discount and profit.

## Project structure

```
sql/
└── sales_analysis.sql   data exploration, sales and profit by category, region and state, loss orders, discount vs profit
```

## SQL skills shown

- Data exploration with `DESCRIBE`, `DISTINCT` and `COUNT`
- Aggregation with `SUM` and `ROUND`, plus `GROUP BY`
- Filtering with `WHERE` (loss-making orders) and rankings with `ORDER BY … LIMIT`
- Segment analysis: discount level against total profit

## Key insights

- **West** is the most profitable region.
- **Technology** is the most profitable category, and **Furniture** earns the least profit relative to its sales.
- **High discounts** are clearly linked to losses. Discount bands above about 20% have negative total profit.

**Recommendation:** review discount policy, especially on Furniture, and focus growth on high-margin Technology products.

## How to run

1. Download the dataset from Kaggle.
2. Import the CSV into MySQL using the Table Data Import Wizard in MySQL Workbench, with the table name `samplesuperstore`.
3. Run `sql/sales_analysis.sql`.

## Author

**Irin Aktar**, aspiring data scientist · [GitHub](https://github.com/irinaktar2014-bit)
