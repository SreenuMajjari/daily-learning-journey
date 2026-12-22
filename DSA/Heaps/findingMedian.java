/*
Finding Median
Steps to Solve:-
1:-At every index push elements into maxheap
2:-If Maxheap length is greater than min heap plus 1 then pop from max heap to min heap 
3:-If MinHeap Contains more elements then Max heap then pop from MinHeap and send to MinHeap
4:-MinHeap element is less than MaxHeap then push to MaxHeap
5:-Find Median 
*/
import java.util.*;
class findingMedian
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int[] arr=new int[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.nextInt();
	    }
	    double[] res=medianHeap(arr);
	    System.out.println(Arrays.toString(res));
	}
	public static double[] medianHeap(int[] arr){
	    int n=arr.length;
	    double[] res=new double[n];
	    PriorityQueue<Integer>pq=new PriorityQueue<>();
	    PriorityQueue<Integer>pq1=new PriorityQueue<>(Collections.reverseOrder());
	    for(int i=0;i<n;i++){
	        
	        pq1.add(arr[i]);
	        if(pq1.size() > pq.size() + 1){
                pq.add(pq1.poll());
            }
            
            if(pq.size() > pq1.size()){
                pq1.add(pq.poll());
            }
            if(!pq.isEmpty() && pq.peek() < pq1.peek()){
                int max=pq.poll();
                int min=pq1.poll();
                pq.add(min);
                pq1.add(max);
            }
            if(pq1.size() > pq.size()){
                res[i]=pq1.peek();
            }
            else{
                res[i]=(pq.peek() + pq1.peek())/2.0;
            }
	        
	        
	    }
	    return res;
	}
}