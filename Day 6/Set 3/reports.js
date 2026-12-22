// Day 6 - Set 3: Telecom Usage and Billing Reporting
// Assumed collection: usageEvents
// Documents include: { eventTime: Date, sessionDurationSeconds: Number,
//                      cellTowerId: String, dataUsedMb: Number }

// 1. Hourly usage
db.usageEvents.aggregate([
  { $match: { eventTime: { $type: "date" }, dataUsedMb: { $type: "number" } } },
  {
    $group: {
      _id: { $hour: "$eventTime" },
      totalUsageMb: { $sum: "$dataUsedMb" },
      eventCount: { $sum: 1 }
    }
  },
  { $sort: { _id: 1 } }
]);

// 2. Average session length
db.usageEvents.aggregate([
  { $match: { sessionDurationSeconds: { $type: "number" } } },
  {
    $group: {
      _id: null,
      averageSessionLengthSeconds: { $avg: "$sessionDurationSeconds" }
    }
  },
  { $sort: { averageSessionLengthSeconds: -1 } }
]);

// 3. Busiest cell tower by number of usage events
db.usageEvents.aggregate([
  { $match: { cellTowerId: { $exists: true, $ne: null } } },
  {
    $group: {
      _id: "$cellTowerId",
      usageEventCount: { $sum: 1 },
      totalUsageMb: { $sum: "$dataUsedMb" }
    }
  },
  { $sort: { usageEventCount: -1 } },
  { $limit: 1 }
]);
