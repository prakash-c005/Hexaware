// DAY 7 SET 1 - MongoDB $lookup pipelines
// Assumed collections: shipments, deliveryEvents, customers, carriers.
// Join keys must have matching BSON types.

// 1 Shipments with delivery events
db.shipments.aggregate([
 {$lookup:{from:"deliveryEvents",localField:"_id",foreignField:"shipmentId",as:"events"}},
 {$unwind:{path:"$events",preserveNullAndEmptyArrays:true}},
 {$sort:{_id:1,"events.eventTime":1}}
]);

// 2 Customers with their shipments
db.customers.aggregate([
 {$lookup:{from:"shipments",localField:"_id",foreignField:"customerId",as:"shipments"}},
 {$sort:{customerName:1}}
]);

// 3 Carriers with delay statistics
db.carriers.aggregate([
 {$lookup:{from:"shipments",let:{cid:"$_id"},pipeline:[
  {$match:{$expr:{$eq:["$carrierId","$$cid"]}}},
  {$match:{deliveredDate:{$type:"date"},expectedDeliveryDate:{$type:"date"}}},
  {$project:{delayDays:{$dateDiff:{startDate:"$expectedDeliveryDate",endDate:"$deliveredDate",unit:"day"}}}}
 ],as:"completedShipments"}},
 {$addFields:{shipmentCount:{$size:"$completedShipments"},averageDelayDays:{$avg:"$completedShipments.delayDays"}}},
 {$sort:{averageDelayDays:-1}}
]);
