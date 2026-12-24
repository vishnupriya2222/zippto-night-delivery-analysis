# Zippto Night Owl Analysis

**Name:** G. Vishnu Priya  
**Course:** Data Analytics

## Question
Zippto launched midnight to 4 AM delivery in 4 cities 8 weeks ago.
The CFO thinks nights burn cash. Growth says they build a habit.
This report settles it with data.

## Definitions
- Night = 00:00 to 04:00 IST
- Since launch = 28 September 2026 onwards
- Cleaned data only: delivered orders, duplicates and test orders removed, city names fixed, timestamps converted to IST

## Cleaning
- Removed 3,702 duplicate rows
- Removed test orders
- Converted 1,02,224 UTC timestamps to IST
- Fixed city names: Bombay = Mumbai, BLR/Bangalore = Bengaluru, Gurgaon = Gurugram, Hyd = Hyderabad
- Linked refunds to the original order

## Answers

| No. | Question | Answer |
|---|---|---|
| 1 | Cleaned delivered orders | 3,16,981 |
| 2 | Net GMV by city since launch | Mumbai Rs 2,91,64,027; Bengaluru Rs 2,89,01,520; Gurugram Rs 1,70,17,373; Hyderabad Rs 1,42,42,214 |
| 3 | Night orders share | 16.89% |
| 4 | Average order value | Night Rs 475.08, Day Rs 575.30 |
| 5 | On-time % | Night 80.31%, Day 66.58% |
| 6 | Contribution margin per order | Night -Rs 24.36, Day +Rs 94.88 |
| 7 | Most negative night margin city | Hyderabad, -Rs 71.98 per order |
| 8 | Night repeat rate | 85.72% |
| 9 | Refund rate | Night 2.72%, Day 1.81% |
| 10 | Duplicate rows removed | 3,702 |
| 11 | UTC timestamp rows | 1,02,224 |
| 12 | Experiment | Free delivery 0.747 orders/user, Control 0.650, Lift +14.85% |

SQL queries for all answers are in `answers.sql`.

## Conclusion
Both teams are partly right.

The CFO is right on money: night orders lose Rs 24.36 per order,
while day orders make Rs 94.88 per order. Hyderabad is the worst city
for night margin.

The Growth team is right on habit: 85.72% of night customers ordered
again, and free delivery increased night orders per user by 14.85%.

Recommendation: Do not stop night delivery everywhere.
Keep it in Mumbai and Bengaluru, reduce cost or add a minimum order
value / delivery fee in Hyderabad and Gurugram, and test again.
