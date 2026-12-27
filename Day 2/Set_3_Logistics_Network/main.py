"""Set 3 – Logistics Network and Delivery Windows."""
from collections import deque
import re

# Task 1: BST for hub codes, height measured in edges (empty tree = -1)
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
            if value == cur.value: return True
            cur = cur.left if value < cur.value else cur.right
        return False
    def height(self, node):
        if node is None: return -1
        return 1 + max(self.height(node.left), self.height(node.right))

# Task 2: Hash map lookup and repeated scan at same hub
def repeated_scans(records):
    seen, duplicates = set(), []
    for tracking, hub in records:
        key = (tracking.strip().casefold(), hub.strip().casefold())
        if key in seen: duplicates.append((tracking, hub))
        else: seen.add(key)
    return duplicates

# Task 3: Ten-hub adjacency list; BFS shortest-hop route; DFS reachability
def bfs_path(graph, start, end):
    q, parent = deque([start]), {start: None}
    while q:
        u = q.popleft()
        if u == end: break
        for v in graph.get(u, []):
            if v not in parent: parent[v] = u; q.append(v)
    if end not in parent: return []
    path, cur = [], end
    while cur is not None: path.append(cur); cur = parent[cur]
    return path[::-1]

def dfs_reachable(graph, start):
    visited, order = set(), []
    def visit(u):
        visited.add(u); order.append(u)
        for v in graph.get(u, []):
            if v not in visited: visit(v)
    if start in graph: visit(start)
    return order

# Task 4: Highest-average fixed 4-hour window
def best_four_hour_window(counts):
    if len(counts) < 4: raise ValueError("At least 4 hourly counts are required")
    total = sum(counts[:4])
    best_total, best_start = total, 0
    for i in range(4, len(counts)):
        total += counts[i] - counts[i-4]
        if total > best_total: best_total, best_start = total, i-3
    window = counts[best_start:best_start+4]
    return best_start, window, best_total / 4

# Task 5: Palindrome route, ignoring case and separators
def is_route_palindrome(route):
    codes = re.sub(r"[^A-Za-z0-9]", "", route).casefold()
    left, right = 0, len(codes)-1
    while left < right:
        if codes[left] != codes[right]: return False
        left += 1; right -= 1
    return True

def main():
    print("SET 3 – LOGISTICS NETWORK AND DELIVERY WINDOWS")
    print("\nTask 1: Hub-code BST and height")
    order = ["HUB-M", "HUB-C", "HUB-T", "HUB-A", "HUB-E", "HUB-R", "HUB-Z"]
    tree = BST()
    for hub in order: tree.insert(hub)
    print("  Insertion order:", order)
    print("  Search HUB-R:", tree.search("HUB-R"), "| Search HUB-X:", tree.search("HUB-X"))
    print("  Tree height (edges):", tree.height(tree.root))
    sorted_tree = BST()
    for hub in sorted(order): sorted_tree.insert(hub)
    print("  Height after sorted insertion:", sorted_tree.height(sorted_tree.root))
    print("  Sorted insertion creates a skewed tree and can degrade operations to O(n).")

    print("\nTask 2: Parcel tracking hash map")
    scans = [
        ("PKG-100", "HUB-A"), ("PKG-200", "HUB-B"),
        ("PKG-100", "HUB-A"), ("PKG-100", "HUB-C"),
        ("PKG-300", "HUB-A"), ("PKG-300", "HUB-A")
    ]
    print("  Repeated scans at same hub:", repeated_scans(scans))

    print("\nTask 3: Ten-hub network")
    graph = {
        "HUB-A": ["HUB-B", "HUB-C"], "HUB-B": ["HUB-D", "HUB-E"],
        "HUB-C": ["HUB-F"], "HUB-D": ["HUB-G"], "HUB-E": ["HUB-G", "HUB-H"],
        "HUB-F": ["HUB-H"], "HUB-G": ["HUB-I"], "HUB-H": ["HUB-I"],
        "HUB-I": ["HUB-J"], "HUB-J": []
    }
    for hub, neighbors in graph.items(): print(f"  {hub}: {neighbors}")
    print("  Fewest-hop route HUB-A -> HUB-J:", bfs_path(graph, "HUB-A", "HUB-J"))
    print("  Hubs reachable from central depot HUB-A:", dfs_reachable(graph, "HUB-A"))

    print("\nTask 4: Highest-average 4-hour parcel window")
    hourly = [30, 35, 40, 45, 50, 80, 90, 85, 70, 60, 55, 50]
    start, window, average = best_four_hour_window(hourly)
    print("  Hourly parcel counts:", hourly)
    print(f"  Best window starts at hour {start}: {window}; average={average:.2f} parcels/hour")

    print("\nTask 5: Route palindrome")
    for route in ["HUB-A -> HUB-B -> HUB-A", "Hub-A / Hub-B / Hub-C", "A-B-C-B-A"]:
        print(f"  {route!r} -> {is_route_palindrome(route)}")

if __name__ == "__main__":
    main()
