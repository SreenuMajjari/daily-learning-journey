// Minimum Number of Food Buckets to Feed the Hamsters
/*
This is DP Problem 
How we have to do is
There are certain number of hamsters and we need to feed then with minimum.
We can feed 1 for both adajecnet
Take an Example:- H.H.H Here answer is 2
    first after H we feed to both side H ans=1
    then another H came but is not givinen food so feed it

This is leetcode Number 2086

*/
import java.util.*;
class Main{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        String s=sc.nextLine();
        int res=minimNumFoodBucketstoFeed(s);
        System.out.println(res);
        
    }
    public static int minimNumFoodBucketstoFeed(String s){
        int n=s.length();
        char[] arr=s.toCharArray();
        int ans=0;
        for(int i=0;i<n;i++){
            if(arr[i]=='H'){
                if((i>0 && arr[i-1] == 'B') || (i+1 < n && arr[i+1] == 'B')){
                    continue;
                }
                if(i + 1<n && arr[i+1] == '.'){
                    arr[i+1]='B';
                    ans++;
                }
                else if(i > 0 && arr[i-1]=='.'){
                    arr[i-1]='B';
                    ans++;
                }
        
                else{
                    return -1;
                }
            }
        }
        return ans;
    }
}