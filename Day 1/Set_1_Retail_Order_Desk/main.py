"""Set 1: Retail Order Desk - all five Day 1 tasks."""
import csv
import random
import time
from datetime import datetime, timedelta
from pathlib import Path
from collections import deque

BASE = Path(__file__).resolve().parent
CSV_FILE = BASE / "orders.csv"

def create_orders_csv(count=50000):
    random.seed(10)
    start = datetime(2026, 1, 1, 9, 0)
    with CSV_FILE.open("w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=["orderId", "customerId", "amount", "createdAt"])
        writer.writeheader()
        for order_id in range(1, count + 1):
            writer.writerow({
                "orderId": order_id,
                "customerId": random.randint(1000, 9000),
                "amount": round(random.uniform(100, 10000), 2),
                "createdAt": (start + timedelta(seconds=order_id * 7)).isoformat()
            })

def load_orders():
    if not CSV_FILE.exists():
        create_orders_csv()
    with CSV_FILE.open(newline="", encoding="utf-8") as file:
        rows = list(csv.DictReader(file))
    for row in rows:
        row["orderId"] = int(row["orderId"])
        row["customerId"] = int(row["customerId"])
        row["amount"] = float(row["amount"])
    return rows

def linear_search(records, target):
    for record in records:
        if record["orderId"] == target:
            return record
    return None

def binary_search(records, target):
    low, high = 0, len(records) - 1
    while low <= high:
        middle = (low + high) // 2
        if records[middle]["orderId"] == target:
            return records[middle]
        if records[middle]["orderId"] < target:
            low = middle + 1
        else:
            high = middle - 1
    return None

def bubble_sort_desc(records):
    data = records[:]
    for end in range(len(data) - 1, 0, -1):
        swapped = False
        for index in range(end):
            if data[index]["amount"] < data[index + 1]["amount"]:
                data[index], data[index + 1] = data[index + 1], data[index]
                swapped = True
        if not swapped:
            break
    return data

def merge_sort_desc(records):
    if len(records) <= 1:
        return records[:]
    middle = len(records) // 2
    left = merge_sort_desc(records[:middle])
    right = merge_sort_desc(records[middle:])
    merged, i, j = [], 0, 0
    while i < len(left) and j < len(right):
        if left[i]["amount"] >= right[j]["amount"]:
            merged.append(left[i]); i += 1
        else:
            merged.append(right[j]); j += 1
    return merged + left[i:] + right[j:]

def find_duplicate_orders(records):
    seen, duplicates = set(), []
    for record in records:
        minute = datetime.fromisoformat(record["createdAt"]).replace(second=0, microsecond=0)
        key = (record["customerId"], record["amount"], minute)
        if key in seen:
            duplicates.append(record)
        else:
            seen.add(key)
    return duplicates

class CustomStack:
    def __init__(self):
        self.items = []
    def push(self, item):
        self.items.append(item)
    def pop(self):
        return self.items.pop() if self.items else None

class CustomQueue:
    def __init__(self):
        self.items, self.front = [], 0
    def enqueue(self, item):
        self.items.append(item)
    def dequeue(self):
        if self.front >= len(self.items):
            return None
        item = self.items[self.front]
        self.front += 1
        return item

def greedy_change(amount, denominations):
    result = []
    for coin in sorted(denominations, reverse=True):
        count, amount = divmod(amount, coin)
        result.extend([coin] * count)
    return result if amount == 0 else None

def minimum_change_dp(amount, denominations):
    dp = [float("inf")] * (amount + 1)
    choice = [None] * (amount + 1)
    dp[0] = 0
    for value in range(1, amount + 1):
        for coin in denominations:
            if coin <= value and dp[value - coin] + 1 < dp[value]:
                dp[value] = dp[value - coin] + 1
                choice[value] = coin
    if dp[amount] == float("inf"):
        return None
    result, current = [], amount
    while current:
        coin = choice[current]
        result.append(coin)
        current -= coin
    return result

def main():
    orders = load_orders()
    print("SET 1 - RETAIL ORDER DESK")
    print(f"Loaded {len(orders):,} orders from orders.csv")

    target = 43210
    start = time.perf_counter()
    linear_result = linear_search(orders, target)
    linear_seconds = time.perf_counter() - start
    start = time.perf_counter()
    binary_result = binary_search(orders, target)  # orderId is already ascending in CSV
    binary_seconds = time.perf_counter() - start
    print(f"\nTask 1 - Search order ID {target}: linear found={linear_result is not None}, binary found={binary_result is not None}")
    print(f"Linear search: {linear_seconds:.6f}s | Binary search: {binary_seconds:.6f}s")

    sample = orders[:10000]
    start = time.perf_counter(); bubble = bubble_sort_desc(sample); bubble_seconds = time.perf_counter() - start
    start = time.perf_counter(); merged = merge_sort_desc(sample); merge_seconds = time.perf_counter() - start
    start = time.perf_counter(); builtin = sorted(sample, key=lambda row: row["amount"], reverse=True); builtin_seconds = time.perf_counter() - start
    print("\nTask 2 - Descending amount sort on 10,000 records")
    print(f"Bubble: {bubble_seconds:.4f}s | Merge: {merge_seconds:.4f}s | Built-in: {builtin_seconds:.4f}s")
    print("Merge sort matches built-in:", [r["amount"] for r in merged] == [r["amount"] for r in builtin])
    print("Top three amounts:", [r["amount"] for r in merged[:3]])

    duplicate_test = orders[:]
    duplicate_test[1] = dict(duplicate_test[0])
    duplicates = find_duplicate_orders(duplicate_test)
    print(f"\nTask 3 - Duplicate orders in test data: {len(duplicates)}")

    stack = CustomStack()
    stack.push("edit order 101"); stack.push("edit order 102")
    queue = CustomQueue()
    for order_id in [101, 102, 103]: queue.enqueue(order_id)
    print("\nTask 4 - Custom Stack undo:", stack.pop())
    print("Custom Queue dispatch order:", [queue.dequeue(), queue.dequeue(), queue.dequeue()])
    builtin_stack = ["edit order 101", "edit order 102"]
    builtin_queue = deque([101, 102, 103])
    print("Built-in list stack pop:", builtin_stack.pop(), "| deque queue popleft:", builtin_queue.popleft())

    denominations, refund = [1, 3, 4], 6
    greedy = greedy_change(refund, denominations)
    optimal = minimum_change_dp(refund, denominations)
    print(f"\nTask 5 - Refund={refund}, denominations={denominations}")
    print(f"Greedy={greedy} ({len(greedy)} coins); DP={optimal} ({len(optimal)} coins)")
    print("Greedy counterexample: 4+1+1 uses 3 coins; DP finds 3+3 using 2 coins.")

if __name__ == "__main__":
    main()
