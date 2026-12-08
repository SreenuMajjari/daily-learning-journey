/*
LeetCode 2256 — Minimum Average Difference

This problem can be solved using prefix sums. However, I solved it using both prefix and suffix sums.

At every index:
1. Calculate the average of all elements on the left side, including the current index.
2. Calculate the average of the remaining elements on the right side (from i + 1 to n - 1).
3. Find the absolute difference between these two averages.
4. The index with the minimum average difference is the answer.

Finally, return the index with the smallest average difference.
*/
import java.util.*;
class Main{
    public static void main(String[] args) {
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int[] arr=new int[n];
        for(int i=0;i<n;i++){
            arr[i]=sc.nextInt();
        }
        int ans =minimumAverageDifference(arr);
        System.out.println(ans);
    }
    public static int minimumAverageDifference(int[] nums) {
        if(nums.length <= 1){
            return 0;
        }
        
        int len=nums.length;//6
        int left=1;
        int right=len - 1;


        long[] prefix=new long[len];
        prefix[0]=nums[0];
        for(int i=1;i<len;i++){
            prefix[i]=prefix[i-1] + nums[i];
        }

        long[] suffix = new long[len];
        suffix[len - 1]=nums[len-1];
        for(int i=len-2;i>=0;i--){
            suffix[i]=nums[i]+suffix[i+1];
        }
        int minIndex=-1;
        long mindiff=Integer.MAX_VALUE;
        for(int i=0;i<len;i++){
            long first = prefix[i]/left;
            long last = (i != len -1) ? suffix[i + 1]/right : 0;
            
                
            int f = (int) Math.round(first);
            int s = (int) Math.round(last);
            int res = Math.abs(f - s);
            if(mindiff > res){
                mindiff=res;
                minIndex=i;
            }
            left++;
            right--;
            
            
        }
        return minIndex;
    }
}