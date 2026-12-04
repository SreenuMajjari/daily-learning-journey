// Longest Common SubSequence 
import java.util.*;
public class LongestCommonSubSequence{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    String s=sc.nextLine();
	    String s1=sc.nextLine();
	    int result=longestCommonSubSequence(s,s1);
	    System.out.println(result);
	}
	public static int longestCommonSubSequence(String s1,String s2){
	    int len1=s1.length();
	    int len2=s2.length();
	    int[][] dp=new int[len1 + 1][len2 + 1];
	    for(int i=1;i<=s1.length();i++){
	        for(int j=1;j<=len2;j++){
	            if(s1.charAt(i-1) == s2.charAt(j-1)){
	                dp[i][j]=1 + dp[i-1][j-1];
	            }
	            else{
	                dp[i][j]=Math.max(dp[i-1][j],dp[i][j-1]);
	            }
	        }
	    }
	    return dp[len1][len2];
	}
}