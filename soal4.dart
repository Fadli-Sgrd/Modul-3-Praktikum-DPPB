import 'dart:io';
import 'dart:math';

class UnionFind {
  late List<int> parent;

  UnionFind(int n) {
    parent = List.generate(n + 1, (i) => i);
  }

  int find(int x) {
    if (parent[x] != x) parent[x] = find(parent[x]);
    return parent[x];
  }

  void union(int x, int y) {
    int rootX = find(x);
    int rootY = find(y);
    if (rootX != rootY) parent[rootY] = rootX;
  }
}

int desaku(List<int> B, List<int> G, List<List<int>> edges) {
  int N = B.length - 1;
  UnionFind uf = UnionFind(N);
  for (var e in edges) {
    uf.union(e[0], e[1]);
  }

  Map<int, List<int>> groupBebek = {};
  for (int i = 1; i <= N; i++) {
    int root = uf.find(i);
    groupBebek.putIfAbsent(root, () => []).add(B[i]);
  }

  int totalKetidakpuasan = 0;
  G.sort();

  for (var fav in groupBebek.values) {
    fav.sort();
    double median;
    int size = fav.length;

    if (size % 2 == 1) {
      median = fav[size ~/ 2].toDouble();
    } else {
      median = (fav[(size ~/ 2) - 1] + fav[size ~/ 2]) / 2.0;
    }

    int cost(int g) {
      int sum = 0;
      for (var b in fav) sum += (b - g).abs();
      return sum;
    }

    int lowerBound(List<int> arr, double val) {
      int l = 0, r = arr.length;
      while (l < r) {
        int mid = (l + r) >> 1;
        if (arr[mid] < val) {
          l = mid + 1;
        } else {
          r = mid;
        }
      }
      return l;
    }

    int pos = lowerBound(G, median);
    int best = 1 << 62;
    if (pos < G.length) best = min(best, cost(G[pos]));
    if (pos - 1 >= 0) best = min(best, cost(G[pos - 1]));
    totalKetidakpuasan += best;
  }

  return totalKetidakpuasan;
}

void main() {
  List<String> input = stdin.readLineSync()!.split(' ');
  int N = int.parse(input[0]);
  int M = int.parse(input[1]);
  int K = int.parse(input[2]);

  List<int> B = [0];
  B.addAll(stdin.readLineSync()!.split(' ').map(int.parse));
  List<int> G = stdin.readLineSync()!.split(' ').map(int.parse).toList();

  List<List<int>> edges = [];
  for (int i = 0; i < K; i++) {
    var pair = stdin.readLineSync()!.split(' ').map(int.parse).toList();
    edges.add(pair);
  }

  int hasil = desaku(B, G, edges);
  print(hasil);
}
