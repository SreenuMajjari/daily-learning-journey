/*
Leetcode 1844
At odd indices we have digits and inplace of this 
replace prev char + this digits then we will get as char add inplace of digit

*/
import java.util.*;
class Main
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    String s=sc.nextLine();
	    System.out.println(replaceDigits(s));
	}
	public static String replaceDigits(String s){
	    char[] ch=s.toCharArray();
	    for(int i=1;i<ch.length;i+=2){
	        char prev=ch[i-1];
	        int digit=ch[i]-'0';
	        ch[i]=(char)(prev+digit);
	    }
	    return new String(ch);
	}
}