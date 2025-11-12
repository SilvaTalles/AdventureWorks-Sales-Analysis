# AdventureWorks Sales Analytics  
**Tools:** SQL Server & Metabase  
**Dataset:** AdventureWorks 2016  
**Project focus:** End-to-end data analysis.

---

## Project Overview  
The goal of this project was to explore AdventureWorks’ sales performance and profitability trends. We used SQL Server for data analysis and Metabase for visualization.  
The work included:  
- Designing a unified data view (`vw_SalesFact`) to join sales, product, and territory data  
- Cleaning and preparing data for analysis  
- Building visual dashboards in Metabase  
- Extracting useful insights on revenue, profitability, and product performance  

This project simulates a real-world business intelligence process for a retail manufacturing company.

---

## Data Preparation Summary  
A SQL view was created to join data from:  
- `Sales.SalesOrderHeader` and `Sales.SalesOrderDetail` (order-level data)  
- `Production.Product` and `Sales.Customer` (product and customer dimensions)  
- `Sales.SalesTerritory` (regional data)  

New calculated fields included:  
- `Profit = LineTotal - (StandardCost * OrderQty)`  
- `CustomerType` (B2B / B2C)  

This view served as the single source for all Metabase visualizations.

---

## Revenue and Profit Trends  

### Observation  
We analyzed revenue and profit quarterly to observe business performance over time.  
Both revenue and profit show similar seasonal trends, with noticeable peaks in **Q2 and Q4** of each year.  
Profitability tends to increase slightly faster than revenue during high-sales periods. This suggests effective cost control or higher-margin products being sold during these quarters.  

- **Q4 spikes** likely reflect holiday sales or promotional campaigns.  
- **Q2 increases** could result from spring/summer product launches, such as new bike models.  
- Slower growth periods coincide with inventory or demand transitions between seasons.  

**Insight:** The company’s profitability closely follows seasonal demand. This highlights chances to optimize inventory and marketing in off-peak quarters.

---

## Regional Performance  

### Observation  
Regional analysis indicates that:  
- **North America** leads in total revenue and profit, contributing the majority of company performance.  
- **Europe** ranks second, showing balanced revenue and profit ratios.  
- **Pacific and Central regions** generate much lower sales volumes, with thin profit margins.  

### Interpretation  
- The strength of North America indicates a solid brand presence and market maturity.  
- Lower performance in smaller territories may suggest limited market reach or distribution issues.  

**Insight:** Expanding distribution and marketing efforts in the Pacific and Central regions could diversify revenue sources and lessen reliance on North American sales.

---

## Top 10 Most Profitable Products  

### Observation  
The top products mainly come from the **Mountain Bikes** and **Road Bikes** categories.  
The best-seller — **Mountain-100 Black, 48** — shows a significantly higher profit compared to others, followed by several models from the Road series.  

### Interpretation  
- These bikes combine high sales volume with good profit margins.  
- They likely drive the profitability spikes in Q4.  
- A few accessory items also appear in the top 10, indicating potential in complementary sales.  

**Insight:** Keeping stock available and offering bundle promotions with top-performing bikes could boost revenue further.

---

## Bottom 10 Products by Profit  

### Observation  
The lowest-performing items show:  
- Very low or even negative profits.  
- Several of these are **Bike components** and **Accessories**, like wheel assemblies and handlebars.  
- These products may have high production costs relative to their prices or low sales frequency.  

### Interpretation  
- These could be niche or replacement items not suited for high-volume sales.  
- Some items might have outdated pricing or production inefficiencies.  

**Insight:** Regularly reviewing cost structures and pricing for low-margin products could prevent profit loss and free up inventory for high-performing items.

---

## Dashboard Overview  
The dashboard presents these insights in a clear visual format:  

> Sales Overview | Line chart (Revenue & Profit by Quarter) | Understand growth and seasonality  
> Regional Analysis | Bar chart by Territory | Identify geographic performance gaps  
> Product Insights | Top 10 / Bottom 10 bars | Discover profit leaders and laggards  

Each visualization includes a global filter by **Date** and **Location**, allowing for dynamic exploration of business performance.

---

## Key Insights Summary  

> **Seasonality** | Q2 and Q4 show strong sales peaks | Focus promotions and production before Q4  
> **Geography** | North America dominates revenue | Invest in underperforming regions to diversify  
> **Product mix** | Mountain and Road bikes lead profit | Prioritize production and marketing on these  
> **Low performers** | Accessories and components reduce profit | Reassess pricing and cost strategies  

---

## Next Steps  
If this were a live business case, the next steps would include:  
- Building a **forecasting model** to predict sales per quarter.  
- Incorporating **customer segmentation** to track B2B vs B2C performance over time.  
- Automating data refresh in Metabase to monitor monthly KPIs in real time.

---

## Personal Reflection  
This project was a valuable experience in turning raw data into business insights. Working directly with SQL and Metabase helped me understand the full analytical process, from query design and data modeling to visualization and storytelling. It deepened my knowledge of SQL optimization, business intelligence structure, and the significance of clean data modeling.

---
**Author:** Talles Silva  
Physics BSc @ UFG-Brazil | Aspiring Data Scientist
Reach me: [LinkedIn](https://www.linkedin.com/in/talles-silva-625598331/)

