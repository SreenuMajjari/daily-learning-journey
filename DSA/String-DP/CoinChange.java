/*
Coin Change
They will give Array with target 
We need to find minumum number of coins are requeried to form the target
Ex:-
[1 5 5] Target = 11
Target = 0  1   2   3   4   5   6   7   8   9   10  11
         0  1   2   3   4   1   2   3   4   5   2   3
*/
import java.util.*;
class CoinChange{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int[] arr=new int[n];
        for(int i=0;i<n;i++){
            arr[i]=sc.nextInt();
        }
        int target=sc.nextInt();
        System.out.println(coinChanga(arr,target));
    }
    public static int coinChanga(int[] arr,int target){
        int n=arr.length;
        int[] dp=new int[target + 1];
        Arrays.fill(dp,target + 1);
        dp[0]=0;
        
        for(int i=1;i<=target;i++){
            for(int x:arr){
                if(i >= x){
                    dp[i]=Math.min(dp[i],1+dp[i-x]);
                }
            }
        }
        if(dp[target] == 1 + target){
            return -1;
        }
        return dp[target];
    }
}