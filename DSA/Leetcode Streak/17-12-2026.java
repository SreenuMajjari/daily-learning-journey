/*
Leetcode 3872
1. Build L[] to find the longest arithmetic sequence ending at every index.
2. Build R[] to find the longest arithmetic sequence starting at every index.
3. Try changing one element and extend either the left or right sequence.
4. If possible, connect both sides using the same common difference and update the maximum.
*/

import java.util.*;

class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int n = sc.nextInt();

        int[] nums = new int[n];

        for (int i = 0; i < n; i++) {
            nums[i] = sc.nextInt();
        }

        System.out.println(longestArithmetic(nums));
    }

    public static int longestArithmetic(int[] nums) {

        int n = nums.length;

        if (n <= 2) return n;

        int[] L = new int[n];
        int[] R = new int[n];

        L[0] = 1;
        L[1] = 2;

        for (int i = 2; i < n; i++) {

            if (nums[i] - nums[i - 1] ==
                nums[i - 1] - nums[i - 2]) {

                L[i] = L[i - 1] + 1;

            } else {
                L[i] = 2;
            }
        }

        R[n - 1] = 1;
        R[n - 2] = 2;

        for (int i = n - 3; i >= 0; i--) {

            if (nums[i + 1] - nums[i] ==
                nums[i + 2] - nums[i + 1]) {

                R[i] = R[i + 1] + 1;

            } else {
                R[i] = 2;
            }
        }

        int ans = 0;

        for (int i = 0; i < n; i++) {
            ans = Math.max(ans, L[i]);
        }

        for (int i = 0; i < n - 1; i++) {
            ans = Math.max(ans, L[i] + 1);
        }

        for (int i = 1; i < n; i++) {
            ans = Math.max(ans, R[i] + 1);
        }

        for (int i = 1; i < n - 1; i++) {

            if ((nums[i + 1] - nums[i - 1]) % 2 != 0) {
                continue;
            }

            int d = (nums[i + 1] - nums[i - 1]) / 2;

            int left = 1;

            if (i >= 2 && L[i - 1] >= 2 &&
                nums[i - 1] - nums[i - 2] == d) {

                left = L[i - 1];
            }

            int right = 1;

            if (i + 2 < n && R[i + 1] >= 2 &&
                nums[i + 2] - nums[i + 1] == d) {

                right = R[i + 1];
            }

            ans = Math.max(ans, left + 1 + right);
        }

        return ans;
    }
}
