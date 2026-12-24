# SQL Analysis – Short Insights
Database: `ecommerce.db` (table `orders`, 51,271 rows) | Queries: `ecommerce_queries.sql`

1. **Highest-revenue market: APAC** – 3.58M (28.3% of revenue), followed by EU (2.94M, 23.2%) and US (2.30M, 18.2%). Canada is the smallest at 67K but has the best margin (26.5%).
2. **Weakest market margin: EMEA** – 5.4% on 805K revenue, versus about 12% for APAC, EU and US.
3. **Top region: Central** – 2.82M (22.3% of all sales). Southeast Asia has high sales (884K) but only 17.6K profit.
4. **Most profitable category: Technology** – highest average profit per line (65.46) and total profit (663K). Office Supplies has the lowest average profit (16.58) but the most order lines (31,267).
5. **Least profitable sub-category: Tables** – a total loss of 64,114 even with strong sales. Fasteners and Labels are the lowest positive earners. Copiers (258K) and Phones (217K) lead profit.
6. **Highest-discount category: Furniture** – average discount 16.8% (up to 85%), compared with 13.7% for Office Supplies and 13.5% for Technology. This matches Furniture's weak profit.
7. **Loss-making orders:** 12,534 lines (24.4% of all lines, 7,538 orders) lost 920K in total. The largest losses are mostly lines with discounts of 50–85%, e.g. the Cubify CubeX 3D Printer (−6,600 at 70% discount).
8. **Top product by profit: Canon imageCLASS 2200 Advanced Copier** (25.2K). Smart phones (Cisco, Motorola, Nokia) fill several of the top 10.
9. **Top customer: Tom Ashbrook** – 40.5K sales. The top 10 customers each spent 30K–40K.
10. **Most-used ship mode: Standard Class** – 60% of lines, averaging 5 days and a cost of 19.96. Second Class is 20.1%, First Class 14.6% and Same Day 5.3% (cost 42.96 on average).
11. **Trend:** Sales grew every year (2.26M in 2011 to 4.29M in 2014). Each year peaks in Q4 (highest month Nov 2014, 555K) and dips in Jan–Feb.

**Recommendation:** Cap discounts at around 30–40% on Furniture, Tables and machine-type items, and review EMEA and Southeast Asia pricing and costs.
