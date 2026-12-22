// Kth kthSmallestElement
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
	    int k=sc.nextInt();
	    System.out.println(kthSmallestElement(arr,k));
	}
	public static int kthSmallestElement(int[] arr,int k){
	    int n=arr.length;
	    PriorityQueue<Integer>pq=new PriorityQueue<>();
	    for(int i=0;i<n;i++){
	        pq.add(arr[i]);
	    }
	    while(!pq.isEmpty()){
	        int top=pq.poll();
	        if(!pq.isEmpty() && top == pq.peek()){
	            if(k == 1){
	                return top;
	            }
	            continue;
	        }
	        else{
	            k=k-1;
	            if(k == 0){
	                return top;
	            }
	        }
	    }
	    return -1;
	}
}