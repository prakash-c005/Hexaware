// MongoDB 8.0 - run in mongosh after selecting TelecomDB.
use('TelecomDB');

db.notificationLog.drop();
db.notificationLog.insertMany([
 { notificationId: 1, subscriberId: 3001, message: "Low balance", isRead: false },
 { notificationId: 2, subscriberId: 3001, message: "Recharge reminder", isRead: true },
 { notificationId: 3, subscriberId: 3004, message: "Low balance", isRead: false },
 { notificationId: 4, subscriberId: 3004, message: "Validity reminder", isRead: false },
 { notificationId: 5, subscriberId: 3002, message: "Offer available", isRead: true }
]);

db.createView("vw_unread_notification_count","notificationLog",[
 { $match: { isRead: false } },
 { $group: { _id: "$subscriberId", unreadCount: { $sum: 1 } } },
 { $project: { _id: 0, subscriberId: "$_id", unreadCount: 1 } },
 { $sort: { subscriberId: 1 } }
]);
db.vw_unread_notification_count.find();
