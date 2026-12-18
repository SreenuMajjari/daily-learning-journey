/*
Leetcode 3500
1. Prefix Sum: Calculate prefix sums to get the sum of any subarray efficiently.
2. DP Initialization: Create a dp[] array where dp[i] stores the minimum cost from index i to the end.
3. Try Partitions: Use two loops to try every possible subarray starting at index i and ending at j.
4. Find Minimum: Calculate the cost of each partition, add the remaining DP cost dp[j+1], and update dp[i] with the minimum value.
*/

import java.util.*;
class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        int n = sc.nextInt();

        int[] nums = new int[n];
        int[] cost = new int[n];

        for (int i = 0; i < n; i++) {
            nums[i] = sc.nextInt();
        }

        for (int i = 0; i < n; i++) {
            cost[i] = sc.nextInt();
        }

        int k = sc.nextInt();

        System.out.println(minimumCost(nums, cost, k));
    }

    public static long minimumCost(int[] nums, int[] cost, int k) {

        int n = nums.length;

        long[] prefixNums = new long[n + 1];
        long[] prefixCost = new long[n + 1];

        for (int i = 0; i < n; i++) {
            prefixNums[i + 1] = prefixNums[i] + nums[i];
            prefixCost[i + 1] = prefixCost[i] + cost[i];
        }

        long[] dp = new long[n + 1];

        Arrays.fill(dp, Long.MAX_VALUE);
        dp[n] = 0;

        for (int i = n - 1; i >= 0; i--) {

            for (int j = i; j < n; j++) {

                long current =
                    prefixNums[j + 1] *
                    (prefixCost[j + 1] - prefixCost[i])
                    + (long) k *
                    (prefixCost[n] - prefixCost[i])
                    + dp[j + 1];

                dp[i] = Math.min(dp[i], current);
            }
        }

        return dp[0];
    }
}
