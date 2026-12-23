// SET 3: Single-document atomic stock update.
// Single-document $inc is atomic and does not require a multi-document transaction.
const { MongoClient } = require("mongodb");
const uri = "mongodb://127.0.0.1:27017";
const client = new MongoClient(uri);

async function reserveStock() {
  try {
    await client.connect();
    const db = client.db("RetailInventoryDB");
    const products = db.collection("Products");

    const productId = 2;
    const quantity = 3;

    const result = await products.updateOne(
      { productId, stock: { $gte: quantity } },
      { $inc: { stock: -quantity } }
    );

    if (result.modifiedCount === 1) {
      console.log("Stock reserved successfully.");
    } else {
      console.log("Product not found or insufficient stock.");
    }

    console.log("Product after update:",
      await products.findOne({ productId }));
  } catch (err) {
    console.error("Stock update failed:", err.message);
  } finally {
    await client.close();
  }
}

reserveStock().catch(console.error);
