SET 2 - AIRLINE SEAT BOOKING NOTES

Atomic booking
- Check and claim the seat, then insert the booking inside one transaction.
- The conditional seat update requires status = AVAILABLE. Only one competing session
  can successfully change that seat to BOOKED.
- The UNIQUE constraint on (FlightId, SeatNo) is a second line of protection against
  duplicate bookings.
- If booking insertion fails, rollback also restores the seat to AVAILABLE.

Two-session demonstration
1. In Session 1, begin a transaction and update the chosen seat from AVAILABLE to BOOKED.
   Keep the transaction open.
2. In Session 2, run the same conditional UPDATE for the same FlightId and SeatNo.
3. Under READ COMMITTED, Session 2 waits for Session 1's lock. If Session 1 commits,
   Session 2's update affects zero rows because the seat is now BOOKED. If Session 1
   rolls back, Session 2 can claim it.
4. Under SERIALIZABLE, SQL Server uses stronger range/key locking to prevent
   conflicting reads/inserts; the second session waits or receives a conflict/deadlock
   that must be handled. The unique constraint still protects against duplicates.

RANK versus DENSE_RANK
- RANK assigns equal rank to tied fares and leaves gaps after ties.
  Example fares 5200, 4500, 4500 => ranks 1, 2, 2.
- DENSE_RANK also assigns equal rank to ties but does not leave gaps.
  Example fares 5200, 4500, 4500 => ranks 1, 2, 2.

Running revenue
- SUM(Fare) OVER (PARTITION BY FlightId ORDER BY BookingDate, BookingId
  ROWS UNBOUNDED PRECEDING) calculates cumulative revenue for each flight.

MongoDB equivalent
- Start a session and use withTransaction().
- Read the seat, conditionally change AVAILABLE to BOOKED, and insert booking
  document with the same session.
- Any failure aborts both writes. Multi-document transaction needs replica set/sharding.
