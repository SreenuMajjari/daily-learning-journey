
/*
Sliding Window Maximum
1. Create a Max Heap: Store each element as {value, index} so we can track its position.
2. Insert the first K elements: Find the maximum of the first window using pq.peek() and store it in the result.
3. Slide the window: Insert the next element and remove outdated elements whose index is smaller than the current window's starting index.
4. Store the maximum: Take pq.peek()[0] and store it in the result for every window.
*/
import java.util.*;
class slidingWindowMax{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int[] arr=new int[n];
        for(int i=0;i<n;i++){
            arr[i]=sc.nextInt();
        }
        int k=sc.nextInt();
        int[] res=maxWindow(arr,k);
        System.out.println(Arrays.toString(res));
    }
    public static int[] maxWindow(int[] arr,int k){
        int n=arr.length;
        int[] res=new int[n - k + 1];
        
        PriorityQueue<int[]>q=new PriorityQueue<>((a,b)->Integer.compare(b[0],a[0]));
        for(int i=0;i<k;i++){
            q.add(new int[]{arr[i],i});
        }
        int[] pair=q.peek();
        res[0]=pair[0];
        for(int i=1;i<n - k + 1;i++){
            q.add(new int[]{arr[i + k - 1],i + k - 1});
            
            while(!q.isEmpty() && q.peek()[1] < i){
                q.poll();
            }
            res[i]=q.peek()[0];
            
        }
        return res;
        
    }
}
