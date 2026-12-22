/*
Minimum Cost to Connect Ropes
Remember in 4 steps
1. Insert all ropes into Min Heap.
2. Extract two smallest ropes.
3. Add their sum to total cost and insert the sum back.
4. Repeat until one rope remains.
*/
import java.util.*;
class minCostRopes{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int[] arr=new int[n];
        for(int i=0;i<n;i++){
            arr[i]=sc.nextInt();
        }
        int res=minCost(arr);
        System.out.println(res);
    }
    public static int minCost(int[] arr){
        int n=arr.length;
        PriorityQueue<Integer>pq=new PriorityQueue<>();
        for(int i=0;i<n;i++){
            pq.add(arr[i]);
        }
        int totalCost=0;
        while(pq.size() > 1){
            int a=pq.poll();
            int b=pq.poll();
            int sum =a+b;
            totalCost += sum;
            pq.add(sum);
        }
        return totalCost;
    }
}