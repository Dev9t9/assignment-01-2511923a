## Storage Systems

To meet the four primary goals of the hospital network, I have designed a polyglot storage architecture:

1.  **Goal 1 (Predict Patient Readmission)**: I chose a **Data Lakehouse (e.g., Delta Lake)**. This system stores vast amounts of historical treatment data in its natural format while providing the structured performance needed for ML frameworks (like Scikit-learn or TensorFlow) to train robust predictive models. The Lakehouse allows for time-travel to see patient states at the time of past admissions.
2.  **Goal 2 (Plain English Queries)**: I implemented a **Vector Database (e.g., Pinecone or Weaviate)**. Clinical notes and patient histories are converted into semantic embeddings. This allows doctors to use natural language to find contextually relevant events (e.g., "cardiac event") even if the specific keyword isn't present in the discharge summary, which a traditional keyword search would miss.
3.  **Goal 3 (Management Reports)**: I utilized a **Cloud Data Warehouse (e.g., BigQuery)**. These reports (bed occupancy, costs) require heavy aggregation over millions of rows. A columnar-store warehouse is optimized for these OLAP workloads, allowing management to generate monthly insights in seconds.
4.  **Goal 4 (Real-time vitals)**: I integrated a **Time-Series Database (or a streaming layer into the Lakehouse)**. Real-time vitals from ICU monitors generate high-velocity, high-volume data. Using a streaming ingestion engine (like Kafka) to feed these into the Data Lakehouse ensures they are stored durably for real-time monitoring and future clinical analysis.

## OLTP vs OLAP Boundary

In this design, the **OLTP (Online Transactional Processing)** boundary exists at the Electronic Health Record (EHR) system's primary relational database (e.g., PostgreSQL). This system handles the day-to-day CRUD operations: registering a patient, updating a live prescription, or billing a procedure. It is optimized for low-latency, single-row consistency.

The **OLAP (Online Analytical Processing)** system begins at the data ingestion gateway. Once data is replicated from the EHR (via Change Data Capture) and streamed from ICU devices into the Data Lakehouse or Data Warehouse, it enters the analytical realm. Here, the focus shifts from individual transactions to large-scale data modeling, ML training, and complex join-heavy aggregations used for hospital-wide insights.

## Trade-offs

A significant trade-off in this architecture is **Complex System Synchronization**. By moving data from the transactional EHR to a Vector DB for search and a Warehouse for reporting, we introduce "Data Latency." The reporting layer might not reflect a patient registered 10 seconds ago.

**Mitigation**: I would mitigate this by implementing a **Lambda Architecture** for critical paths. For high-priority data (like ICU vitals and cardiac event updates), I would use a real-time streaming pipeline (Speed Layer) that feeds the monitoring dashboards and Vector DB immediately, while the batch layer handles the heavier historical processing for management reports. This ensures that clinical users have the latest context while management still gets consistent, cost-optimized monthly reports.
