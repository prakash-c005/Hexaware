// MongoDB 8.0 - run in mongosh after selecting RetailDB.
use('RetailDB');

db.orders.drop();
db.orders.insertMany([
  { orderId: 1001, customerId: 1, status: "Pending", total: 1598 },
  { orderId: 1002, customerId: 2, status: "Shipped", total: 399 },
  { orderId: 1003, customerId: 1, status: "Pending", total: 799 },
  { orderId: 1004, customerId: 2, status: "Delivered", total: 8999 }
]);

db.createView(
  "vw_order_status_counts",
  "orders",
  [
    { $group: { _id: "$status", orderCount: { $sum: 1 } } },
    { $project: { _id: 0, orderStatus: "$_id", orderCount: 1 } },
    { $sort: { orderStatus: 1 } }
  ]
);
db.vw_order_status_counts.find();
