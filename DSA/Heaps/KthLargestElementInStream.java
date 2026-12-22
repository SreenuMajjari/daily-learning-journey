
/*
Kth Largest Element in a Stream Leetcode 703
1. Create a Min Heap to maintain the k largest elements.
2. Initialize the heap: Insert every element from the initial array.
3. Maintain heap size: If pq.size() > k, remove the smallest element using poll().
4. Add new elements: Insert the incoming value and again check whether heap size exceeds k.
5. Return the answer: pq.peek() gives the kth largest element.
*/
import java.util.*;
class KthLargest{
    PriorityQueue<Integer>pq=new PriorityQueue<>();
    int k;
    public KthLargest(int k,int[] arr){
        this.k=k;
        for(int i=0;i<arr.length;i++){
            pq.add(arr[i]);
            if(k < pq.size()){
                pq.poll();
            }
        }
    }
    public int add(int value){
        pq.add(value);
        if(k < pq.size()){
            pq.poll();
        }
        return pq.peek();
    }
}
class Main{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int k=sc.nextInt();
        int n=sc.nextInt();
        int[] arr=new int[n];
        for(int i=0;i<n;i++){
            arr[i]=sc.nextInt();
        }
        KthLargest insert=new KthLargest(k,arr);
        int m=sc.nextInt();
        List<Integer>list=new ArrayList<>();
        list.add(null);
        for(int i=0;i<m;i++){
            int value=sc.nextInt();
            
            int res=insert.add(value);
            list.add(res);
            
        }
        System.out.println(list);
        
    }
}
