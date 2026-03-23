## ETL Decisions

### Decision 1 — Standardizing Date Formats
Problem: The raw `date` column contains multiple implicit date formats (`YYYY-MM-DD`, `DD/MM/YYYY`, `DD-MM-YYYY`), which prevents aggregate temporal analysis (like month-over-month trends).
Resolution: I built a transformation step to parse these various string formats into a standardized `YYYY-MM-DD` ISO date format. During loading, I extracted the `year`, `month`, and `day` components to populate a `dim_date` dimension table. I also created a surrogate integer key (e.g., `20230829`) to serve as the foreign key.

### Decision 2 — Handling Missing Store City (NULL values)
Problem: The `store_city` column is occasionally missing (NULL) for valid transactions (e.g., row TXN5033 for "Mumbai Central" missing the city "Mumbai", and TXN5044 for "Chennai Anna" missing "Chennai").
Resolution: I utilized the `store_name` string to impute the missing city. Since the store names consistently prefix their city (e.g., "Mumbai Central", "Chennai Anna"), I established a mapping logic during the ETL process that automatically fills the `store_city` dimension attribute based on the recognizable `store_name`.

### Decision 3 — Unifying Inconsistent Categories
Problem: The `category` column features both inconsistent casing (e.g., "electronics" vs. "Electronics") and inconsistent pluralization (e.g., "Grocery" vs. "Groceries"), causing aggregations by category to unnecessarily split.
Resolution: I applied a standard string manipulation function during the transformation phase to convert all categories to Title Case and map synonyms to a single canonical category name (e.g., "electronics" directly mapped to "Electronics", and both "Grocery" and "Groceries" merged into standard "Grocery"). This results in unified, accurate dimensions in `dim_product`.
