// Leetcode 2295
import java.util.*;
class Main
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int[] arr=new int[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.nextInt();
	    }
	    int m=sc.nextInt();
	    int[][] op=new int[m][2];
	    for(int i=0;i<m;i++){
	        for(int j=0;j<2;j++){
	            op[i][j]=sc.nextInt();
	        }
	    }
	    System.out.println(Arrays.toString(operations(arr,op)));
	}
	public static int[] operations(int[] arr,int[][] op){
	    Map<Integer,Integer>map=new HashMap<>();
	    int n=arr.length;
	    for(int i=0;i<n;i++){
	        map.put(arr[i],i);
	    }
	    for(int i=0;i<op.length;i++){
	        int oldVal=op[i][0];
	        int newVal=op[i][1];
	        if(map.containsKey(oldVal)){
	            int index=map.get(oldVal);
	            arr[index]=newVal;
	            map.put(newVal,index);
	            map.remove(oldVal);
	        }
	    }
	    return arr;
	}
}