# E-commerce Business Performance Analysis

An end-to-end business analytics project focused on evaluating e-commerce performance through data cleaning, exploratory analysis, structured querying, and interactive reporting. Leveraging Python, SQL Server, and Power BI to examine sales trends, product performance, customer purchasing behaviour, geographic sales distribution, and cancellation patterns.

---

## 1. Project Overview

E-commerce businesses generate large volumes of transaction data through their online platforms. Analysing this data helps businesses understand sales performance, customer behaviour, product demand, and potential operational challenges.

This project focuses on a UK-based online retail business that sells gifts and homeware products to customers across multiple countries.

The objective is to transform raw transaction data into meaningful business insights and provide a structured view of business performance through data analysis and interactive visualisation.

## 2. Business Objectives

The project aims to answer the following business questions:

- How has sales performance changed over time?
- Which products are purchased most frequently and contribute significantly to sales?
- How many products do customers purchase per transaction?
- How do customers differ in purchasing frequency and sales contribution?
- Which geographical markets contribute to overall sales?
- What patterns can be observed in cancellation activity?
- What business strategies could be considered based on the analytical findings?

## 3. Tools and Technologies

| Technology | Application |
|---|---|
| Python | Data cleaning, preparation, and exploratory data analysis |
| Pandas & NumPy | Data manipulation and numerical operations |
| Matplotlib & Seaborn | Exploratory data visualisation |
| SQL Server / SSMS | Structured querying and business analysis |
| Power BI | Interactive dashboard development and reporting |
| DAX | KPI calculations and analytical measures |
| GitHub | Project documentation and version control |

## 4. Project Workflow

The project follows a structured data analytics workflow:

1. **Business Understanding:** Define the business problem, objectives, and analytical requirements.
2. **Data Cleaning and Preparation:** Inspect the dataset, handle duplicates and missing values, and prepare the data for analysis.
3. **Exploratory Data Analysis:** Examine sales, products, customers, geography, and cancellation patterns using Python.
4. **SQL Analysis:** Perform structured queries to investigate business questions and calculate relevant metrics.
5. **Dashboard Development:** Build an interactive Power BI dashboard to communicate the analytical results.
6. **Business Insights:** Interpret the findings and develop recommendations based on the available data.

## 5. Power BI Dashboard Preview

The Power BI report is organised into four analytical sections, each focusing on a different aspect of e-commerce business performance.

### 5.1 Sales Overview

Provides a high-level view of overall sales performance, key business metrics, and monthly sales trends.

![Sales Overview](Dashboard/Sales_Overview.png)

### 5.2 Product Performance

Examines product-level sales contribution, purchasing quantities, and product performance patterns.

![Product Performance](Dashboard/Product_Performance.png)

### 5.3 Customer Analysis

Explores customer purchasing behaviour, transaction frequency, and customer sales contribution.

![Customer Analysis](Dashboard/Customer_Analysis.png)

### 5.4 Geographic & Cancellation Analysis

Presents geographic sales distribution and cancellation activity across different periods and markets.

![Geographic and Cancellation Analysis](Dashboard/Geographic_and_Cancellation_Analysis.png)

*Note: The dashboard screenshots are static previews. The interactive report is available as a Power BI file in the repository.*

## 6. Key Areas of Analysis

The analysis focuses on five major business areas:

- **Sales Performance:** Understanding sales trends and changes over time.
- **Product Performance:** Evaluating product demand and sales contribution.
- **Customer Behaviour:** Examining repeat purchasing, transaction frequency, and customer sales contribution.
- **Geographic Performance:** Understanding sales distribution across countries and geographic market concentration.
- **Cancellation Analysis:** Examining cancellation activity and identifying periods requiring further investigation.

## 7. Business Insights and Recommendations

The analysis is used to identify business patterns and translate them into practical recommendations.

The recommendations focus on:

- Strengthening existing markets and investigating international market opportunities.
- Evaluating product performance using both sales quantity and sales value.
- Developing customer engagement and repeat-purchase strategies.
- Understanding differences in customer purchasing frequency and sales contribution.
- Monitoring cancellation patterns and investigating potential operational factors.

Refer to the Business Requirements Document and Business Findings & Recommendations report for further details.

## 8. Dataset Information

The project uses an online retail transaction dataset containing approximately 500,000 rows and eight original attributes, as described in the original dataset documentation.

The dataset includes:

- Transaction number
- Transaction date
- Product number
- Product description
- Unit price
- Quantity
- Customer number
- Country

The dataset contains cancellation-related records, identified through transaction identifiers beginning with the letter `C`. Negative quantity values are also associated with cancellation activity.

The dataset is used for educational and analytical purposes.

## 9. Limitations

The analysis is limited to the information available in the transaction dataset.

The following information is not available:

- Product costs and operating expenses.
- Actual profit margins.
- Marketing campaign expenditure and performance.
- Customer feedback and cancellation reasons.
- Inventory and stock availability records.
- Delivery and fulfilment performance.

Consequently, the project evaluates sales contribution and purchasing behaviour rather than actual profitability. Cancellation patterns are examined without assuming a definitive cause.

## 10. Expected Business Value

This project demonstrates how transaction data can be transformed into structured business information through data cleaning, analytical querying, and visual reporting.

The resulting analysis provides a foundation for understanding business performance, identifying opportunities for improvement, and supporting more informed commercial decisions.

---

**Project Category:** Business Analytics | Data Analysis | Business Intelligence

**Technologies:** Python | SQL Server | Power BI
