// MongoDB 8.0 - run in mongosh after selecting InsuranceDB.
use('InsuranceDB');

db.customerCommunications.drop();
db.customerCommunications.insertMany([
 { communicationId: 1, customerId: 101, type: "Complaint", status: "Unresolved", subject: "Claim delay" },
 { communicationId: 2, customerId: 102, type: "Query", status: "Resolved", subject: "Premium details" },
 { communicationId: 3, customerId: 101, type: "Complaint", status: "Unresolved", subject: "Policy correction" },
 { communicationId: 4, customerId: 103, type: "Complaint", status: "Resolved", subject: "Address update" }
]);

db.createView("vw_unresolved_complaints","customerCommunications",[
 { $match: { type: "Complaint", status: "Unresolved" } },
 { $project: { _id: 0, communicationId: 1, customerId: 1, subject: 1, status: 1 } }
]);
db.vw_unresolved_complaints.find();
