// This is longest palindromic sub sequence
/*
Means it can take any charcter from first to last in the string
and making the palindrome
Examples:-bbbab
Output:- bbbb
Example-1:-abcda
Output:-aba || aca || ada
*/
import java.util.*;
class LongestPalindromicSubSequence{
    public static void main(String[] args) {
        Scanner sc=new Scanner(System.in);
        String s=sc.nextLine();
        System.out.println(LPS(s));
    }
    public static int LPS(String s){
        String rev=StringBuilder(s).reverse.toString();
        int [][] dp=new int[s.length() + 1][s.length() + 1];
        return dp[s.length()][s.length()];
    }
}