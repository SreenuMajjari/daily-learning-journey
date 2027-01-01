import java.util.*;
class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter n (number of nodes): ");
        int n = sc.nextInt();

        System.out.print("Enter number of edges: ");
        int m = sc.nextInt();

        int[][] edges = new int[m][2];
        if (m > 0) {
            System.out.println("Enter each edge (u v):");
            for (int i = 0; i < m; i++) {
                edges[i][0] = sc.nextInt();
                edges[i][1] = sc.nextInt();
            }
        }

        int[] score = new int[n];
        System.out.println("Enter " + n + " scores:");
        for (int i = 0; i < n; i++) {
            score[i] = sc.nextInt();
        }

        Solution sol = new Solution();
        int result = sol.maxProfit(n, edges, score);
        System.out.println("Max Profit: " + result);

        sc.close();
    }
}

class Solution {
    public int maxProfit(int n, int[][] edges, int[] score) {
        if (edges.length == 0) {
            Arrays.sort(score);
            int total = 0;
            for (int i = 0; i < n; i++) total += (i + 1) * score[i];
            return total;
        }

        int[] pre = new int[n];
        for (int[] e : edges) pre[e[1]] |= 1 << e[0];

        int full = (1 << n) - 1;
        int[] dp = new int[1 << n];
        Arrays.fill(dp, -1);
        dp[0] = 0;

        for (int mask = 0; mask < full; mask++) {
            if (dp[mask] < 0) continue;
            int pos = Integer.bitCount(mask) + 1;
            for (int rest = full ^ mask; rest != 0; rest &= rest - 1) {
                int v = Integer.numberOfTrailingZeros(rest);
                if ((mask & pre[v]) != pre[v]) continue;
                int next = mask | (1 << v);
                dp[next] = Math.max(dp[next], dp[mask] + pos * score[v]);
            }
        }

        return dp[full];
    }
}
