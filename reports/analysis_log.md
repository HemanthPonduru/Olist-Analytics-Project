# Olist E-commerce Analytics – Business Analysis Log

## Investigation 1: Seller Delivery Performance

### 1. Business question

Which sellers show unusually high late-delivery rates, and are delays more strongly associated with seller handling time or carrier transit time?

### 2. Dataset and methodology

Used the Olist orders, order items, sellers and geolocation datasets.

- Joined orders to order items and seller information.
- Calculated approximate straight-line seller-to-customer distance using postal-code coordinates.
- Compared late and on-time deliveries.
- Separated handling time (purchase to carrier handover) from transit time (carrier handover to customer delivery).
- Used unique order IDs when reporting order-level counts.

### 3. Key findings

#### Foz do Iguaçu seller

Seller ID: `54965bbe3e4f07ae045b90b0b8541f52`

| Metric | Late orders | On-time orders |
|---|---:|---:|
| Items analysed | 26 | 55 |
| Average distance | 981.46 km | 856.41 km |
| Average handling | 38.88 days | 5.33 days |
| Average transit | 13.57 days | 9.24 days |

#### São Luís seller

Seller ID: `06a2c3af7b3aee5d69171b0e14f0ee87`

| Metric | Late items | On-time items |
|---|---:|---:|
| Items analysed | 94 | 306 |
| Average distance | 1,860.54 km | 1,973.53 km |
| Average handling | 11.15 days | 3.02 days |
| Average transit | 18.37 days | 11.12 days |

### 4. Further investigation: Foz do Iguaçu, November 2017

The seller's monthly analysis identified November 2017 as an unusual period.

| Metric | Late orders | On-time orders |
|---|---:|---:|
| Unique orders | 22 | 20 |
| Average handling | 38.88 days | 5.46 days |
| Maximum handling | 41.46 days | 12.57 days |

The late-order handling-time range was 20.49–41.46 days.

A separate join-count verification returned 26 item-level rows representing 22 unique late orders.

### 5. Business interpretation

The November 2017 results show a strong association between unusually long pre-carrier handling times and late deliveries for this seller.

The difference between late and on-time average handling time was 33.42 days.

This suggests that seller-side order processing or the period before carrier handover deserves further investigation.

The São Luís comparison shows longer handling and transit times among late items, suggesting that both stages warrant investigation.

### 6. Limitations

- These are observational results and do not establish causation.
- Item-level and order-level counts must not be mixed.
- Postal-code coordinates provide approximate straight-line distances, not actual road or courier routes.
- Timestamp anomalies and recording practices may affect calculated durations.
- The dataset does not establish why a particular order was delayed.

### 7. Potential business recommendations

1. Investigate order-processing and carrier-handover records for the Foz do Iguaçu seller during November 2017.
2. Review handling-time performance separately from transit-time performance.
3. Monitor seller-level late-delivery rates and handling-time averages.
4. Investigate high-delay sellers and regions before assigning operational responsibility.

**Investigation status:** Initial analysis completed. Root cause not established.