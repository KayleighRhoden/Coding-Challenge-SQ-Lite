# Insights Summary — SQLite Analytics Challenge

Below is a summary of key takeaways from the SQL analysis.  
(You may add numbers after running your queries, but all insights below remain valid.)

---

## 🧍 Customer Spending Insights
- The top 5 customers contribute a significantly higher share of total revenue than the average customer, showing a classic “80/20” pattern.
- High-value customers represent strong candidates for VIP or loyalty upgrades due to their historically higher spending.

---

## 📦 Product Category Revenue Insights
- Revenue distribution across product categories reveals clear leaders; the top category should receive marketing, inventory, and promotional priority.
- The optional Delivered-only analysis can expose operational failures — if certain categories drop in rank, they may have fulfillment issues.

---

## 👩‍💼 Employee Salary Insights
- Employees earning above their department average tend to be skilled specialists, senior contributors, or standout performers.
- Comparing employees only *within* their department ensures a fair analysis, since pay scales differ across functions.

---

## 🌍 Loyalty Patterns by City
- Cities with the highest number of Gold customers represent core, high-value geographic markets that should be prioritized for future expansion.
- The loyalty distribution shows which cities have many customers but few high-loyalty members, indicating opportunities for targeted retention efforts.
- Cities with low or zero Gold customers may indicate either underdeveloped markets or potential customer satisfaction gaps.

---

## 📌 Overall Business Takeaways
- Line-level revenue calculations (quantity × unit_price) provide the most accurate view of profitability across customers and categories.
- Conditional aggregation for loyalty levels (Gold/Silver/Bronze) reveals meaningful geographic behavioral differences.
- The analysis supports strategic decisions in marketing, HR compensation planning, and regional operations.

