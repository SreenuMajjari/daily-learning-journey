// Leetcode 1961 easy Problem
import java.util.*;
class Main
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    String s=sc.nextLine();
	    int n=sc.nextInt();
	    String[] arr=new String[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.next();
	    }
	    System.out.println(isPrefixString(s,arr));
	}
	public static boolean isPrefixString(String s,String[] arr){
	    StringBuilder sb=new StringBuilder();
	    for(String x:arr){
	        sb.append(x);
	        if(sb.toString().equals(s)){
	            return true;
	        }
	        if(sb.toString().length() > s.length()){
	            return false;
	        }
	    }
	    return false;
	}
}