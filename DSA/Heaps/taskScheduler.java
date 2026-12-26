
/*
Leetcode:- 621
Task Scheduler – 5 Simple Steps
1. Count the frequency of each task using a HashMap.
2. Insert all distinct tasks into a Max Heap based on frequency.
3. Poll the highest-frequency task, execute it, decrease its frequency, and push it into the Queue with its cooldown availability time if its frequency remains.
4. When a task's cooldown finishes, move it from the Queue back to the Max Heap. If the heap is empty, count an idle interval.
5. Repeat until both the Max Heap and Queue are empty, then return the total CPU time.
*/

import java.util.*;
class taskScheduler{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    char[] arr=new char[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.next().charAt(0);
	    }
	    int k=sc.nextInt();
	    System.out.println(leastInterval(arr,k));
	}
	public static int leastInterval(char[] arr,int k){
	    int n=arr.length;
	    Map<Character,Integer>map=new HashMap<>();
	    for(int i=0;i<n;i++){
	        map.put(arr[i],map.getOrDefault(arr[i],0)+1);
	    }
	    PriorityQueue<Character>pq=new PriorityQueue<>((a,b)->Integer.compare(map.get(b),map.get(a)));
	    for(Map.Entry<Character,Integer>entry:map.entrySet()){
	        pq.add(entry.getKey());
	    }
	    int count=0;
	    StringBuilder sb=new StringBuilder();
	    Queue<int[]>q=new LinkedList<>();
	    
	    while(!pq.isEmpty() || !q.isEmpty()){
	        while(!q.isEmpty() && q.peek()[2] <= count + 1){
	            int[] c=q.poll();
	            char ch=(char)c[0];
	            pq.add(ch);
	            
	        }
	        if(!pq.isEmpty()){
	            char curr=pq.poll();
	            map.put(curr,map.get(curr)-1);
	            count=count+1;
	            if(map.get(curr) > 0){
	                q.add(new int[]{curr,map.get(curr),count + k + 1});
	            }
	            
	        }
	        else{
	            count++;
	        }
	        
	        
	    }
	    return count;
	    
	}
}