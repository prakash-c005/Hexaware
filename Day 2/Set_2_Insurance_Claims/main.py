"""Set 2 – Insurance Claims Processing."""
from collections import deque
import re

# Task 1: BST for claim IDs
class Node:
    def __init__(self, value):
        self.value, self.left, self.right = value, None, None

class BST:
    def __init__(self): self.root = None
    def insert(self, value):
        if self.root is None: self.root = Node(value); return
        cur = self.root
        while True:
            if value < cur.value:
                if cur.left is None: cur.left = Node(value); return
                cur = cur.left
            elif value > cur.value:
                if cur.right is None: cur.right = Node(value); return
                cur = cur.right
            else: return
    def search(self, value):
        cur = self.root
        while cur:
            if cur.value == value: return True
            cur = cur.left if value < cur.value else cur.right
        return False
    def inorder(self, n): return self.inorder(n.left)+[n.value]+self.inorder(n.right) if n else []
    def preorder(self, n): return [n.value]+self.preorder(n.left)+self.preorder(n.right) if n else []
    def postorder(self, n): return self.postorder(n.left)+self.postorder(n.right)+[n.value] if n else []

# Task 2: Normalize policy/date key to catch case/spacing variations
def normalize_claim(policy, incident_date):
    normalized_policy = re.sub(r"\s+", "", policy).casefold()
    normalized_date = re.sub(r"\s+", "", incident_date).casefold()
    return normalized_policy, normalized_date

def find_duplicate_claims(claims):
    seen, duplicates = {}, []
    for claim_id, policy, date in claims:
        key = normalize_claim(policy, date)
        if key in seen: duplicates.append((claim_id, seen[key]))
        else: seen[key] = claim_id
    return duplicates

# Task 3: Directed graph shortest path with BFS and loop detection with DFS
def shortest_path(graph, start, end):
    q, parent = deque([start]), {start: None}
    while q:
        u = q.popleft()
        if u == end: break
        for v in graph.get(u, []):
            if v not in parent:
                parent[v] = u; q.append(v)
    if end not in parent: return []
    path, cur = [], end
    while cur is not None: path.append(cur); cur = parent[cur]
    return path[::-1]

def has_cycle(graph):
    state = {u: 0 for u in graph}
    for vs in graph.values():
        for v in vs: state.setdefault(v, 0)
    def visit(u):
        state[u] = 1
        for v in graph.get(u, []):
            if state[v] == 1: return True
            if state[v] == 0 and visit(v): return True
        state[u] = 2
        return False
    return any(state[u] == 0 and visit(u) for u in state)

# Task 4: Longest consecutive run of days with claims > 100
def longest_exceeding_run(counts, threshold=100):
    best = current = 0
    best_start = start = None
    for i, value in enumerate(counts):
        if value > threshold:
            if current == 0: start = i
            current += 1
            if current > best: best, best_start = current, start
        else: current = 0
    return best_start, best

# Task 5: Merge two sorted lists using two pointers
def merge_sorted(a, b):
    i = j = 0
    merged = []
    while i < len(a) and j < len(b):
        if a[i] <= b[j]: merged.append(a[i]); i += 1
        else: merged.append(b[j]); j += 1
    merged.extend(a[i:]); merged.extend(b[j:])
    return merged

def main():
    print("SET 2 – INSURANCE CLAIMS PROCESSING")
    print("\nTask 1: Claim ID BST")
    ids = [450, 320, 510, 280, 390, 480, 600, 350, 420]
    tree = BST()
    for x in ids: tree.insert(x)
    print("  Inorder:", tree.inorder(tree.root))
    print("  Preorder:", tree.preorder(tree.root))
    print("  Postorder:", tree.postorder(tree.root))
    print("  Search 390:", tree.search(390), "| Search 999:", tree.search(999))
    print("  Inorder traversal returns claims in ascending sorted order.")

    print("\nTask 2: Duplicate / near-duplicate claim detection")
    claims = [
        ("CLM-1001", "POL 88-A", "2026-12-01"),
        ("CLM-1002", "pol88-a", "2026-12-01"),
        ("CLM-1003", "POL-19", "2026-12-02"),
        ("CLM-1004", " POL 19 ", "2026-12-02")
    ]
    print("  Duplicate pairs (new claim, original):", find_duplicate_claims(claims))
    print("  Hash collisions are resolved by dictionary equality checks; distinct keys remain distinct.")

    print("\nTask 3: Approval-stage graph")
    stages = {
        "registration": ["assessment"],
        "assessment": ["surveyor", "settlement"],
        "surveyor": ["settlement"],
        "settlement": []
    }
    print("  Shortest path registration -> settlement:", shortest_path(stages, "registration", "settlement"))
    print("  Loop in approval graph:", has_cycle(stages))
    cyclic = {"registration": ["assessment"], "assessment": ["surveyor"], "surveyor": ["registration"]}
    print("  Loop after adding surveyor -> registration:", has_cycle(cyclic))

    print("\nTask 4: Consecutive days above 100 claims")
    daily = [85, 110, 125, 140, 98, 115, 130, 145, 150, 90, 105, 120]
    start, length = longest_exceeding_run(daily)
    print(f"  Counts={daily}")
    print(f"  Longest run starts at day index {start}, length={length} days")

    print("\nTask 5: Merge two regional sorted claim lists")
    north, south = [101, 108, 115, 130, 145], [103, 110, 120, 125, 150]
    print("  North:", north)
    print("  South:", south)
    print("  Merged:", merge_sorted(north, south))

    print("\nEdge-case checks")
    print("  Empty claim list duplicates:", find_duplicate_claims([]))
    print("  Empty graph path:", shortest_path({}, "A", "B"))
    print("  Empty daily counts:", longest_exceeding_run([]))
    print("  Merge with empty list:", merge_sorted([], [2, 4, 6]))

if __name__ == "__main__":
    main()
