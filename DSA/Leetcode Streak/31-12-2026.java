// 1791. Find Center of Star Graph
import java.util.*;
class Main{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int[][] arr=new int[n][2];
	    for(int i=0;i<n;i++){
	        for(int j=0;j<2;j++){
	            arr[i][j]=sc.nextInt();
	        }
	    }
	    System.out.println(findCenter(arr));
	}
	public static int findCenter(int[][] arr){
	    int indegree[]=new int[arr.length + 2];
        for(int i=0;i<arr.length;i++){
            indegree[arr[i][0]]++;
            indegree[arr[i][1]]++;
        }
        int max=0;
        int index=-1;
        for(int i=0;i<indegree.length;i++){
            if(max < indegree[i]){
                max = indegree[i];
                index =i;
            }
        }
        return index;
	}
}