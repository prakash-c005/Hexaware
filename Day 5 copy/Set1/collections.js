db = db.getSiblingDB("RetailDB");
db.reviews.drop();
db.createCollection("reviews", { validator: { $jsonSchema: {
  bsonType: "object",
  required: ["sku", "customer", "rating", "text"],
  properties: {
    sku: { bsonType: "string" },
    customer: { bsonType: "string" },
    rating: { bsonType: "int", minimum: 1, maximum: 5 },
    text: { bsonType: "string" }
  } } } });
db.reviews.insertMany([
  { sku: "SKU01", customer: "Asha", rating: Int32(5), text: "Good quality" },
  { sku: "SKU02", customer: "Ravi", rating: Int32(3), text: "Pack leaked" },
  { sku: "SKU05", customer: "Meena", rating: Int32(4), text: "Smooth paper", tags: ["school"] }
]);
printjson(db.reviews.find({ rating: { $gte: 4 } }).toArray());
printjson(db.reviews.updateOne({ customer: "Ravi" }, { $set: { rating: Int32(4) } }));
printjson(db.reviews.deleteOne({ customer: "Meena" }));
