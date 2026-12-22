/*
Building Max Heap Using Array 
*/
import java.util.*;
class maxHeapBuilding{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int[] arr=new int[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.nextInt();
	    }
	    buildMaxHeap(arr);
	    System.out.println(Arrays.toString(arr));
	}
	public static void buildMaxHeap(int[] arr){
	    int size=arr.length;
	    for(int i=size/2-1;i>=0;i--){
	        heapifyDown(arr,i);
	    }
	}
	public static void heapifyDown(int[] arr,int index){
	    int size=arr.length;
	    while(true){
	        int left=index * 2 + 1;
	        int right=index * 2 + 2;
	        int small=index;
	        if(left < size && arr[small] < arr[left]){
	            small=left;
	        }
	        if(right < size && arr[small] < arr[right]){
	            small=right;
	        }
	        if(small == index){
	            break;
	        }
	        int temp = arr[small];
	        arr[small]=arr[index];
	        arr[index]=temp;
	        index = small;
	   }
	    
	}
}
