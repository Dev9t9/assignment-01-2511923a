// OP1: insertMany() — insert all 3 documents from sample_documents.json
db.products.insertMany([
  {
    "product_id": "E1001",
    "name": "Sony Noise Cancelling Headphones",
    "category": "Electronics",
    "price": 25000,
    "specs": {
      "voltage": "5V",
      "warranty_months": 24,
      "battery_life": "30 hours"
    },
    "features": ["Bluetooth 5.0", "Active Noise Cancellation"],
    "in_stock": true
  },
  {
    "product_id": "C2001",
    "name": "Men's Cotton T-Shirt",
    "category": "Clothing",
    "price": 999,
    "attributes": {
      "size": ["S", "M", "L", "XL"],
      "color": ["Black", "White", "Navy"],
      "material": "100% Cotton"
    },
    "care_instructions": "Machine wash cold",
    "in_stock": true
  },
  {
    "product_id": "G3001",
    "name": "Organic Almond Milk",
    "category": "Groceries",
    "price": 350,
    "nutritional_info": {
      "calories": 60,
      "protein_g": 1,
      "sugar_g": 0
    },
    "allergens": ["Tree Nuts"],
    "expiry_date": ISODate("2024-11-15T00:00:00Z"),
    "in_stock": true
  }
]);

// OP2: find() — retrieve all Electronics products with price > 20000
db.products.find({
  "category": "Electronics",
  "price": { $gt: 20000 }
});

// OP3: find() — retrieve all Groceries expiring before 2025-01-01
db.products.find({
  "category": "Groceries",
  "expiry_date": { $lt: ISODate("2025-01-01T00:00:00Z") }
});

// OP4: updateOne() — add a "discount_percent" field to a specific product
db.products.updateOne(
  { "product_id": "E1001" },
  { $set: { "discount_percent": 15 } }
);

// OP5: createIndex() — create an index on category field and explain why
db.products.createIndex({ "category": 1 });
/* 
Explanation: 
Creating an index on the "category" field is necessary because many queries 
in an e-commerce platform filter products by their category (e.g., retrieving 
all Electronics or Groceries as seen above). Without an index, MongoDB would have to perform 
a collection scan (checking every document) which degrades performance significantly 
as the catalog grows. An index allows fast, targeted retrieval of documents 
matching the specific category.
*/
