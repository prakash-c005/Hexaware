"""Set 3: Hospital Appointment Desk - all five Day 1 tasks."""
import random
import time
from datetime import datetime, timedelta

def linear_search(records, patient_id):
    for patient in records:
        if patient["patient_id"] == patient_id:
            return patient
    return None

def binary_search(records, patient_id):
    low, high = 0, len(records) - 1
    while low <= high:
        middle = (low + high) // 2
        if records[middle]["patient_id"] == patient_id:
            return records[middle]
        if records[middle]["patient_id"] < patient_id:
            low = middle + 1
        else:
            high = middle - 1
    return None

def selection_sort(records):
    data, swaps = records[:], 0
    for i in range(len(data) - 1):
        minimum = i
        for j in range(i + 1, len(data)):
            if (data[j]["urgency"], data[j]["arrival"]) < (data[minimum]["urgency"], data[minimum]["arrival"]):
                minimum = j
        if minimum != i:
            data[i], data[minimum] = data[minimum], data[i]
            swaps += 1
    return data, swaps

def quick_sort(records):
    data, swap_count = records[:], [0]
    def sort(low, high):
        if low >= high:
            return
        pivot = (data[high]["urgency"], data[high]["arrival"])
        i = low
        for j in range(low, high):
            if (data[j]["urgency"], data[j]["arrival"]) <= pivot:
                if i != j:
                    data[i], data[j] = data[j], data[i]
                    swap_count[0] += 1
                i += 1
        if i != high:
            data[i], data[high] = data[high], data[i]
            swap_count[0] += 1
        sort(low, i - 1)
        sort(i + 1, high)
    sort(0, len(data) - 1)
    return data, swap_count[0]

def detect_double_bookings(bookings):
    seen, duplicates = set(), []
    for booking in bookings:
        key = (booking["patient_id"], booking["slot"])
        if key in seen:
            duplicates.append(booking)
        else:
            seen.add(key)
    return duplicates

class CustomQueue:
    def __init__(self):
        self.items, self.front = [], 0
    def enqueue(self, value):
        self.items.append(value)
    def dequeue(self):
        if self.front >= len(self.items):
            return None
        value = self.items[self.front]
        self.front += 1
        return value

class CustomStack:
    def __init__(self):
        self.items = []
    def push(self, value):
        self.items.append(value)
    def pop(self):
        return self.items.pop() if self.items else None

def maximum_appointments_dp(appointments):
    # DP for maximum number of mutually non-overlapping intervals (unit reward each).
    items = sorted(appointments, key=lambda item: item["end"])
    previous = []
    for i, current in enumerate(items):
        compatible = -1
        for j in range(i - 1, -1, -1):
            if items[j]["end"] <= current["start"]:
                compatible = j
                break
        previous.append(compatible)
    dp = [0] * (len(items) + 1)
    for i in range(1, len(items) + 1):
        include = 1 + dp[previous[i - 1] + 1]
        exclude = dp[i - 1]
        dp[i] = max(include, exclude)
    return dp[-1]

def greedy_earliest_finish(appointments):
    chosen, last_end = 0, -1
    for item in sorted(appointments, key=lambda item: item["end"]):
        if item["start"] >= last_end:
            chosen += 1
            last_end = item["end"]
    return chosen

def main():
    print("SET 3 - HOSPITAL APPOINTMENT DESK")
    patients = [{"patient_id": i, "name": f"Patient{i}"} for i in range(1, 20001)]
    random.seed(30)
    targets = [random.randint(1, 20000) for _ in range(1000)]
    start = time.perf_counter()
    for target in targets:
        linear_search(patients, target)
    linear_time = time.perf_counter() - start
    start = time.perf_counter()
    for target in targets:
        binary_search(patients, target)
    binary_time = time.perf_counter() - start
    print("\nTask 1 - 20,000 patients; 1,000 successful lookups")
    print(f"Linear search={linear_time:.6f}s | Binary search={binary_time:.6f}s")

    base = datetime(2026, 12, 27, 9, 0)
    appointments = [{"patient_id": i, "urgency": random.randint(1, 5),
                     "arrival": base + timedelta(minutes=random.randint(0, 300))}
                    for i in range(1, 1001)]
    start = time.perf_counter(); selected, selection_swaps = selection_sort(appointments); selection_time = time.perf_counter() - start
    start = time.perf_counter(); quick, quick_swaps = quick_sort(appointments); quick_time = time.perf_counter() - start
    selected_keys = [(x["urgency"], x["arrival"]) for x in selected]
    quick_keys = [(x["urgency"], x["arrival"]) for x in quick]
    print("\nTask 2 - Sort 1,000 appointments by urgency then arrival")
    print(f"Selection sort: {selection_swaps} swaps, {selection_time:.4f}s")
    print(f"Quick sort: {quick_swaps} swaps, {quick_time:.4f}s")
    print("Both results correctly sorted:", selected_keys == sorted(selected_keys) and quick_keys == sorted(quick_keys))

    bookings = [
        {"patient_id": 101, "slot": "10:00"},
        {"patient_id": 102, "slot": "10:00"},
        {"patient_id": 101, "slot": "10:00"}
    ]
    print("\nTask 3 - Double-booked records:", len(detect_double_bookings(bookings)))

    queue, stack = CustomQueue(), CustomStack()
    for token in ["P001", "P002", "P003"]:
        queue.enqueue(token)
    stack.push("Patient101"); stack.push("Patient102")
    print("\nTask 4 - Walk-in queue next token:", queue.dequeue())
    print("Recently viewed patient from stack:", stack.pop())

    slots = [
        {"start": 0, "end": 30}, {"start": 15, "end": 45},
        {"start": 30, "end": 50}, {"start": 50, "end": 70},
        {"start": 60, "end": 90}, {"start": 70, "end": 85},
        {"start": 90, "end": 110}, {"start": 100, "end": 130}
    ]
    dp_result = maximum_appointments_dp(slots)
    greedy_result = greedy_earliest_finish(slots)
    print("\nTask 5 - Maximum non-overlapping appointments")
    print(f"Dynamic programming={dp_result} | Greedy earliest-finish={greedy_result}")
    print("For unweighted intervals, earliest-finish greedy is optimal; DP provides a comparison.")

if __name__ == "__main__":
    main()
