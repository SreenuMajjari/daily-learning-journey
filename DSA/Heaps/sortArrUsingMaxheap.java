
/*
Sort Array Using Max Heap 
*/
import java.util.*;
class sortArrUsingMaxHeap{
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
	        heapifyDown(arr,i,size);
	    }
	    
	    for(int i=size-1;i>=0;i--){
	        int temp=arr[i];
	        arr[i]=arr[0];
	        arr[0]=temp;
	        heapifyDown(arr,0,i);
	    }
	}
	public static void heapifyDown(int[] arr,int index,int size){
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
