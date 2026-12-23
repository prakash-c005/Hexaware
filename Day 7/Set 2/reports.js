// DAY 7 SET 2 - MongoDB $lookup pipelines
// Assumed collections: loans, customers, repayments.

// 1 Loans with customer details
db.loans.aggregate([
 {$lookup:{from:"customers",localField:"customerId",foreignField:"_id",as:"customer"}},
 {$unwind:{path:"$customer",preserveNullAndEmptyArrays:true}},
 {$project:{loanAmount:1,status:1,branchId:1,customerName:"$customer.customerName"}}
]);

// 2 Loans with repayment history and total repaid
db.loans.aggregate([
 {$lookup:{from:"repayments",localField:"_id",foreignField:"loanId",as:"repayments"}},
 {$addFields:{repaymentCount:{$size:"$repayments"},totalRepaid:{$sum:"$repayments.amount"}}},
 {$sort:{totalRepaid:-1}}
]);

// 3 Last repayment for each loan
db.loans.aggregate([
 {$lookup:{from:"repayments",let:{lid:"$_id"},pipeline:[
  {$match:{$expr:{$eq:["$loanId","$$lid"]}}},
  {$sort:{repaymentDate:-1}},{$limit:1}
 ],as:"lastRepayment"}},
 {$unwind:{path:"$lastRepayment",preserveNullAndEmptyArrays:true}},
 {$project:{loanAmount:1,status:1,lastRepayment:1}}
]);
