db = db.getSiblingDB("HospitalDB");
db.clinical_notes.drop();
db.createCollection("clinical_notes", { validator: { $jsonSchema: {
  bsonType: "object",
  required: ["patientId", "visitId", "diagnosis"],
  properties: {
    patientId: { bsonType: "int" },
    visitId: { bsonType: "int" },
    diagnosis: { bsonType: "string" }
  } } } });
db.clinical_notes.insertMany([
  { patientId: Int32(1), visitId: Int32(1), diagnosis: "Hypertension",
    vitals: { bp: "150/95", pulse: 82 }, advice: "Reduce salt" },
  { patientId: Int32(3), visitId: Int32(3), diagnosis: "Arrhythmia",
    ecgFindings: ["irregular rhythm"], followUpDays: 14 }
]);
printjson(db.clinical_notes.find({ diagnosis: "Hypertension" }).toArray());
