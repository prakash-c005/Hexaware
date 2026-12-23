// DAY 7 SET 3 - MongoDB $lookup pipelines
// Assumed collections: returns, returnsFeedback, saleItems, products.

// 1 Returns with feedback
db.returns.aggregate([
 {$lookup:{from:"returnsFeedback",localField:"_id",foreignField:"returnId",as:"feedback"}},
 {$unwind:{path:"$feedback",preserveNullAndEmptyArrays:true}},
 {$sort:{returnDate:-1}}
]);

// 2 Returns joined to sale item and product
db.returns.aggregate([
 {$lookup:{from:"saleItems",localField:"saleItemId",foreignField:"_id",as:"saleItem"}},
 {$unwind:{path:"$saleItem",preserveNullAndEmptyArrays:true}},
 {$lookup:{from:"products",localField:"saleItem.productId",foreignField:"_id",as:"product"}},
 {$unwind:{path:"$product",preserveNullAndEmptyArrays:true}},
 {$project:{returnDate:1,returnReason:1,productName:"$product.productName"}}
]);

// 3 Feedback statistics by rating
db.returns.aggregate([
 {$lookup:{from:"returnsFeedback",localField:"_id",foreignField:"returnId",as:"feedback"}},
 {$unwind:"$feedback"},
 {$group:{_id:"$feedback.rating",feedbackCount:{$sum:1},averageRating:{$avg:"$feedback.rating"}}},
 {$sort:{_id:-1}}
]);
