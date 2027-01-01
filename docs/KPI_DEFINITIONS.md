%md
# KPI definitions (v1.0)

All dates are reported in IST by order placed time. Source timestamps are UTC.

| KPI | Formula | Includes | Lowest level |
|---|---|---|---|
| Late delivery % | Late delivered orders / delivered orders x 100 | Delivered only; late = delivered more than 10 min after placed | Store, hour |
| Avg delivery time (min) | Average of delivered time - placed time | Delivered only | Store, hour |
| Cancellation % | Cancelled orders / all placed orders x 100 | All orders | Store, day |
| Payment success % (attempt) | Successful attempts / all attempts x 100 | Every payment attempt | Method, gateway, day |
| Net revenue | Sum of (order_amount - discount_amount) | Delivered only | Store, day |
| Average order value | Net revenue / delivered orders | Delivered only | Store, day |

## Open questions for the business
- Does net revenue need refunds and taxes removed?
- Is an order delivered in exactly 10:00 on time? 
Measured in seconds (> 600)
(This draft says yes.)