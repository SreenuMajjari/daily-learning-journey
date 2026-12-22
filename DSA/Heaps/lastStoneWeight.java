
import java.util.*;
class lastStoneWeight
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int[] arr=new int[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.nextInt();
	    }
	    System.out.println(lastStoneWeight(arr));
	}
	public static int lastStoneWeight(int[] arr){
	    int n=arr.length;
	    PriorityQueue<Integer>pq=new PriorityQueue<>(Collections.reverseOrder());
	    for(int i=0;i<n;i++){
	        pq.add(arr[i]);
	    }
	    while(!pq.isEmpty()){
	        int top=pq.poll();
	        if(!pq.isEmpty()){
	            int nxttop=pq.poll();
	            int temp=Math.abs(top - nxttop);
	            pq.add(temp);
	        }
	        else{
	            return top;
	        }
	    }
	    return -1;
	}
}