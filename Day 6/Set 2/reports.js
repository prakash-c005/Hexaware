// Day 6 - Set 2: Insurance Policy Reporting
// Assumed collection: claimsNotes
// Documents include: { status, settlementDays, damageCategory }

// 1. Claims per status
db.claimsNotes.aggregate([
  { $match: { status: { $exists: true, $ne: null } } },
  { $group: { _id: "$status", claimCount: { $sum: 1 } } },
  { $sort: { claimCount: -1 } }
]);

// 2. Average settlement time
db.claimsNotes.aggregate([
  { $match: { settlementDays: { $type: "number" } } },
  {
    $group: {
      _id: null,
      averageSettlementDays: { $avg: "$settlementDays" }
    }
  },
  { $sort: { averageSettlementDays: 1 } }
]);

// 3. Top three damage categories
db.claimsNotes.aggregate([
  { $match: { damageCategory: { $exists: true, $ne: null } } },
  {
    $group: {
      _id: "$damageCategory",
      claimCount: { $sum: 1 }
    }
  },
  { $sort: { claimCount: -1 } },
  { $limit: 3 }
]);
