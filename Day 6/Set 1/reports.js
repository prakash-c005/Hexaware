// Day 6 - Set 1: Retail Sales Reporting
// MongoDB collection assumptions:
// orders: { _id, orderDate, customerId, city, items: [{ productId, productName, quantity, unitPrice }] }
// Run in mongosh.

// 1. Month-wise sales
db.orders.aggregate([
  { $unwind: "$items" },
  {
    $group: {
      _id: {
        year: { $year: "$orderDate" },
        month: { $month: "$orderDate" }
      },
      monthlySales: {
        $sum: { $multiply: ["$items.quantity", "$items.unitPrice"] }
      }
    }
  },
  { $sort: { "_id.year": 1, "_id.month": 1 } }
]);

// 2. Top products by revenue
db.orders.aggregate([
  { $unwind: "$items" },
  {
    $group: {
      _id: "$items.productId",
      productName: { $first: "$items.productName" },
      revenue: {
        $sum: { $multiply: ["$items.quantity", "$items.unitPrice"] }
      }
    }
  },
  { $sort: { revenue: -1 } },
  { $limit: 5 }
]);

// 3. Average basket value per city
db.orders.aggregate([
  {
    $addFields: {
      basketValue: {
        $sum: {
          $map: {
            input: "$items",
            as: "item",
            in: { $multiply: ["$$item.quantity", "$$item.unitPrice"] }
          }
        }
      }
    }
  },
  {
    $group: {
      _id: "$city",
      averageBasketValue: { $avg: "$basketValue" }
    }
  },
  { $sort: { averageBasketValue: -1 } }
]);
