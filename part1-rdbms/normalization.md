## Anomaly Analysis

*   **Insert Anomaly:** We can't record a new item like "P009, Smartwatch" in the CSV without a dummy order and customer, because every row requires an `order_id` (Column A) and `customer_id` (Column B).
*   **Update Anomaly:** "Neha Gupta" (C006) appears in rows 4, 6, 10, 12, and 16. If she moves from Delhi to Noida, we have to manually change `customer_city` (Column E) in all 5 rows. Missing one row leads to data inconsistency.
*   **Delete Anomaly:** Row 13 is the only record for "P008, Webcam" (Columns F-G). If Order ORD1185 is canceled and we delete row 13, all information about the Webcam product is wiped from our system entirely.

## Normalization Justification

I disagree with the manager’s view that a single table is better. While it seems easier at first, it creates massive headaches as the business grows.

Take our sales reps as an example. Deepak Joshi (SR01) has his name, email, and "Mumbai HQ" office address repeated across dozens of rows (like rows 3, 4, 10, 11, and 16). If the Mumbai office moves, someone has to find and change every single one of those rows. If they miss even one, we end up with two different addresses for the same person, which is a classic **Update Anomaly**.

The **Delete Anomaly** is even more dangerous. As seen with the Webcam (P008) in row 13, our entire product catalog depends on current orders. If that one order is deleted, the product vanishes from our records. We also face **Insert Anomalies** where we can't even list new products until someone buys them.

By normalizing to 3NF—creating separate tables for Customers, Products, and SalesReps—we only store these details once. An office move would be one single update in the SalesReps table. It’s not over-engineering; it’s making sure our data doesn't become a mess. Normalization saves space and, more importantly, prevents the kind of data errors that a flat file practically guarantees.

