// SET 1: MongoDB multi-document bank transfer.
// Requires MongoDB replica set/sharded cluster and: npm install mongodb
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017/?replicaSet=rs0";
const client = new MongoClient(uri);

async function main() {
  const session = client.startSession();

  try {
    await client.connect();
    const db = client.db("BankFundsTransferDB");
    const accounts = db.collection("Accounts");
    const transactions = db.collection("Transactions");

    const fromAccount = 101;
    const toAccount = 102;
    const amount = 500;

    await session.withTransaction(async () => {
      const sender = await accounts.findOne(
        { accountId: fromAccount }, { session }
      );
      const receiver = await accounts.findOne(
        { accountId: toAccount }, { session }
      );

      if (!sender || !receiver) throw new Error("Account not found.");
      if (sender.status !== "ACTIVE" || receiver.status !== "ACTIVE")
        throw new Error("Both accounts must be active.");
      if (fromAccount === toAccount) throw new Error("Accounts must differ.");
      if (amount <= 0 || sender.balance < amount)
        throw new Error("Invalid amount or insufficient balance.");

      const debit = await accounts.updateOne(
        { accountId: fromAccount, status: "ACTIVE", balance: { $gte: amount } },
        { $inc: { balance: -amount } },
        { session }
      );
      if (debit.modifiedCount !== 1) throw new Error("Debit failed.");

      const credit = await accounts.updateOne(
        { accountId: toAccount, status: "ACTIVE" },
        { $inc: { balance: amount } },
        { session }
      );
      if (credit.modifiedCount !== 1) throw new Error("Credit failed.");

      await transactions.insertOne({
        fromAccount, toAccount, amount, type: "TRANSFER", date: new Date()
      }, { session });
    }, {
      readConcern: { level: "snapshot" },
      writeConcern: { w: "majority" }
    });

    console.log("Bank transfer committed successfully.");
  } catch (err) {
    console.error("Transfer aborted:", err.message);
  } finally {
    await session.endSession();
    await client.close();
  }
}

main().catch(console.error);
