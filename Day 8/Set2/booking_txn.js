// SET 2: MongoDB seat booking transaction.
// Requires a replica set/sharded cluster and npm install mongodb.
const { MongoClient } = require("mongodb");
const uri = "mongodb://127.0.0.1:27017/?replicaSet=rs0";
const client = new MongoClient(uri);

async function bookSeat() {
  const session = client.startSession();
  try {
    await client.connect();
    const db = client.db("AirlineBookingDB");
    const seats = db.collection("Seats");
    const bookings = db.collection("Bookings");

    const flightId = 1, seatNo = "12A", passengerId = 201, fare = 4500;

    await session.withTransaction(async () => {
      const seat = await seats.findOne(
        { flightId, seatNo }, { session }
      );
      if (!seat) throw new Error("Seat does not exist.");
      if (seat.status !== "AVAILABLE") throw new Error("Seat is already booked.");

      const claim = await seats.updateOne(
        { flightId, seatNo, status: "AVAILABLE" },
        { $set: { status: "BOOKED" } },
        { session }
      );
      if (claim.modifiedCount !== 1) throw new Error("Seat could not be reserved.");

      await bookings.insertOne({
        flightId, seatNo, passengerId, fare, bookingDate: new Date()
      }, { session });
    }, {
      readConcern: { level: "snapshot" },
      writeConcern: { w: "majority" }
    });

    console.log("Seat booking committed.");
  } catch (err) {
    console.error("Booking aborted:", err.message);
  } finally {
    await session.endSession();
    await client.close();
  }
}
bookSeat().catch(console.error);
