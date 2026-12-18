/*
Leetcode 3738
1. Prefix Array: Create left[] to store the longest non-decreasing subarray ending at each index.
2. Suffix Array: Create right[] to store the longest non-decreasing subarray starting at each index.
3. Try Replacing: Consider changing each element and extend the sequence from the left or right side.
4. Combine Both Sides: If nums[i-1] <= nums[i+1], combine left[i-1] + 1 + right[i+1] and update the maximum length.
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

        System.out.println(longestSubarray(nums));
    }

    public static int longestSubarray(int[] nums) {

        int n = nums.length;

        int[] left = new int[n];
        int[] right = new int[n];

        left[0] = 1;

        for (int i = 1; i < n; i++) {

            if (nums[i] >= nums[i - 1]) {
                left[i] = left[i - 1] + 1;
            } else {
                left[i] = 1;
            }
        }

        right[n - 1] = 1;

        for (int i = n - 2; i >= 0; i--) {

            if (nums[i] <= nums[i + 1]) {
                right[i] = right[i + 1] + 1;
            } else {
                right[i] = 1;
            }
        }

        int ans = 1;

        for (int i = 0; i < n; i++) {

            ans = Math.max(ans, left[i]);
            ans = Math.max(ans, right[i]);
        }

        for (int i = 0; i < n; i++) {

            if (i > 0) {
                ans = Math.max(ans, left[i - 1] + 1);
            }

            if (i < n - 1) {
                ans = Math.max(ans, right[i + 1] + 1);
            }

            if (i > 0 && i < n - 1 &&
                nums[i - 1] <= nums[i + 1]) {

                ans = Math.max(ans,
                    left[i - 1] + 1 + right[i + 1]);
            }
        }

        return ans;
    }
}
