"""Set 2: Retail Banking Transaction Review - all five Day 1 tasks."""
import random
import time
from datetime import datetime, timedelta
from collections import defaultdict, deque

def binary_search_count(values, target):
    low, high, comparisons = 0, len(values) - 1, 0
    while low <= high:
        middle = (low + high) // 2
        comparisons += 1
        if values[middle] == target:
            return True, comparisons
        if values[middle] < target:
            low = middle + 1
        else:
            high = middle - 1
    return False, comparisons

def linear_search_count(values, target):
    comparisons = 0
    for value in values:
        comparisons += 1
        if value == target:
            return True, comparisons
    return False, comparisons

def insertion_sort(records):
    data = records[:]
    for i in range(1, len(data)):
        current = data[i]
        j = i - 1
        while j >= 0 and data[j]["posting_date"] > current["posting_date"]:
            data[j + 1] = data[j]
            j -= 1
        data[j + 1] = current
    return data

def merge_sort(records):
    if len(records) <= 1:
        return records[:]
    middle = len(records) // 2
    left, right = merge_sort(records[:middle]), merge_sort(records[middle:])
    result, i, j = [], 0, 0
    while i < len(left) and j < len(right):
        if left[i]["posting_date"] <= right[j]["posting_date"]:
            result.append(left[i]); i += 1
        else:
            result.append(right[j]); j += 1
    return result + left[i:] + right[j:]

def detect_duplicate_postings(records):
    grouped, duplicates = defaultdict(list), []
    for tx in records:
        key = (tx["account"], tx["amount"], tx["merchant"])
        if any(abs((tx["timestamp"] - old).total_seconds()) <= 60 for old in grouped[key]):
            duplicates.append(tx)
        grouped[key].append(tx["timestamp"])
    return duplicates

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

class CustomStack:
    def __init__(self):
        self.items = []
    def push(self, item):
        self.items.append(item)
    def pop(self):
        return self.items.pop() if self.items else None

def divide_and_conquer_min_max(values):
    if len(values) == 1:
        return values[0], values[0]
    if len(values) == 2:
        return min(values), max(values)
    middle = len(values) // 2
    min1, max1 = divide_and_conquer_min_max(values[:middle])
    min2, max2 = divide_and_conquer_min_max(values[middle:])
    return min(min1, min2), max(max1, max2)

def main():
    print("SET 2 - RETAIL BANKING TRANSACTION REVIEW")
    ids = list(range(100001, 200001))
    best = binary_search_count(ids, ids[(len(ids)-1)//2])
    worst = binary_search_count(ids, -1)
    average = sum(binary_search_count(ids, item)[1] for item in ids) / len(ids)
    print("\nTask 1 - Search comparisons for 100,000 sorted transaction IDs")
    print(f"Binary best={best[1]}, average successful={average:.3f}, worst unsuccessful={worst[1]}")
    print(f"Linear best=1, average successful={(len(ids)+1)/2:.1f}, worst=100000")

    base = datetime(2026, 12, 1, 9, 0)
    random.seed(20)
    statement = [{"posting_date": base + timedelta(minutes=random.randint(0, 500)),
                  "transaction_id": i} for i in range(1000)]
    statement[0]["posting_date"] = base
    statement[1]["posting_date"] = base
    insertion = insertion_sort(statement)
    merged = merge_sort(statement)
    same_date_ids = [x["transaction_id"] for x in merged if x["posting_date"] == base]
    print("\nTask 2 - Sorting 1,000 statement records")
    print("Insertion sort and merge sort produce ascending posting dates:", insertion[0]["posting_date"] <= insertion[-1]["posting_date"] and merged[0]["posting_date"] <= merged[-1]["posting_date"])
    print("Original order for equal earliest timestamps:", same_date_ids[:5])
    print("Both implementations are stable: equal-date records retain their input order.")

    transactions = [
        {"account": "AC100", "amount": 250.0, "merchant": "Market", "timestamp": base},
        {"account": "AC100", "amount": 250.0, "merchant": "Market", "timestamp": base + timedelta(seconds=45)},
        {"account": "AC200", "amount": 250.0, "merchant": "Market", "timestamp": base + timedelta(seconds=20)}
    ]
    print("\nTask 3 - Duplicate postings detected:", len(detect_duplicate_postings(transactions)))

    queue, stack = CustomQueue(), CustomStack()
    for txid in ["TX101", "TX102", "TX103"]:
        queue.enqueue(txid)
    stack.push("adjustment A"); stack.push("adjustment B")
    builtin_queue, builtin_stack = deque(["TX101", "TX102"]), ["adjustment A", "adjustment B"]
    print("\nTask 4 - Custom queue next review:", queue.dequeue())
    print("Custom stack reverse last adjustment:", stack.pop())
    print("Built-in deque popleft:", builtin_queue.popleft(), "| built-in list pop:", builtin_stack.pop())

    random.seed(21)
    amounts = [random.randint(1, 100000) for _ in range(10000)]
    amounts[100] = -500
    amounts[900] = 250000
    start = time.perf_counter(); result = divide_and_conquer_min_max(amounts); dc_time = time.perf_counter() - start
    start = time.perf_counter(); brute = (min(amounts), max(amounts)); brute_time = time.perf_counter() - start
    print("\nTask 5 - Minimum and maximum among 10,000 amounts")
    print(f"Divide and conquer={result}, time={dc_time:.6f}s")
    print(f"Brute-force built-ins={brute}, time={brute_time:.6f}s")
    print("Results match:", result == brute)

if __name__ == "__main__":
    main()
