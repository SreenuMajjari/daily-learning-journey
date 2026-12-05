import java.util.*;
public class ZeroOneKnapsack{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int[] weight=new int[n];
	    for(int i=0;i<n;i++){
	        weight[i]=sc.nextInt();
	    }
	    
	    int[] values=new int[n];
	    for(int i=0;i<n;i++){
	        values[i]=sc.nextInt();
	    }
	    int capacity=sc.nextInt();
	    int result=zeroOneKnapsack(weight,values,capacity);
	    System.out.println(result);
	    
	}
    public static int zeroOneKnapsack(int[] weight,int[] values,int capacity){
        int len=weight.length;
        if(len == 0 || capacity == 0){
            return 0;
        }
        int[][] dp=new int[len][capacity + 1];
    	for(int i=0;i<len;i++){
    	    for(int j=0;j<=capacity;j++){
    	       int take=0;
    	       int nottake=(i>0)?dp[i-1][j] : 0;
    	       if(weight[i] <= j){
    	           take = values[i];
    	           if(i>0){
    	               take += dp[i-1][j-weight[i]];
    	           }
    	       }
    	       dp[i][j]=Math.max(take,nottake);
    	   }
        }
        return dp[len- 1][capacity];
    }
}