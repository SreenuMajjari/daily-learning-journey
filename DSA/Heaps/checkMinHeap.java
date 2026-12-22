// Checking MinHeap Or Not 
/*
Min heap means every parent node must less than their chiild node 
*/
import java.util.*;
class checkMinHeap{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int[] arr=new int[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.nextInt();
	    }
	    System.out.println(checkMinHeap(arr));
	}
	public static boolean checkMinHeap(int[] arr){
	    int n=arr.length;
	    for(int i=arr.length/2-1;i>=0;i--){
	        boolean res=heapifyDown(arr,i);
	        if(!res){
	            return false;
	        }
	    }
	    return true;
	}
	public static boolean heapifyDown(int[] arr,int index){
	    int size=arr.length;
	    int left=index * 2 + 1;
	    int right=index * 2 + 2;
	    if(left < size && arr[index] > arr[left]){
	        return false;
	    }
	    if(right < size && arr[index] > arr[right]){
	        return false;
	    }
	    return true;
	}
}