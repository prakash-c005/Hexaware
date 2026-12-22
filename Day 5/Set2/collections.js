db = db.getSiblingDB("BankDB");
db.activity_logs.drop();
db.createCollection("activity_logs", { capped: true, size: 1048576, max: 1000 });
const docs = [];
for (let i = 0; i < 20; i++) {
  docs.push({ customerId: i % 2 === 0 ? 101 : 102,
              event: i % 6 === 4 ? "logout" : "login",
              device: i % 3 === 0 ? "mobile" : "web",
              ts: new Date(Date.UTC(2026, 11, 1, 9, i)) });
}
db.activity_logs.insertMany(docs);
printjson(db.activity_logs.find({ customerId: 101, event: "login" }).sort({ ts: -1 }).limit(5).toArray());
