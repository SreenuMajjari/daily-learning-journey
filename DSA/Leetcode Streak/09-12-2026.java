import java.util.*;
class MathString{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    String s=sc.nextLine();
	    String sub=sc.nextLine();
	    int row=sc.nextInt();
	    char[][] ch=new char[row][2];
	    for(int i=0;i<row;i++){
	        for(int j=0;j<2;j++){
	            ch[i][j]=sc.next().charAt(0);
	        }
	    }
	    System.out.println(matching(s,sub,ch));
	}
	public static boolean matching(String s,String sub,char[][] change){
	    int n=s.length();
	    int m=sub.length();
	    boolean[][] bool=new boolean[128][128];
	    for(char[] ch:change){
	        bool[ch[0]][ch[1]]=true;
	    }
	    for(int i=0;i<n - m + 1;i++){
	        boolean check = true;
	        for(int j=0;j<m;j++){
	            if(s.charAt(i + j) != sub.charAt(j) && !bool[sub.charAt(j)][s.charAt(i + j)]){
	                check=false;
	                break;
	                
	            }
	        }
	        if(check){
	            return true;
	        }
	    }
	    return false;
	}
}