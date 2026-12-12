
// Cycle Detection in an Undirected Graph using DFS
/*
Let's take an example
     0
    / \
   1 - 2
At First we pass 0 as start,-1 as it parent
Then [1,2] are there connected to 0 First 1 Came -> Checking 1 is alreday visited. Not Visited then call dfs 
Here dfs calls(In this call next is 1,parent is 0) dfs(1,0,graph,Visited)
Next for 1 connected cells are [0,2] First 0 came -> check 0 is Visited or not yes it is already Visited
In else condition check 0 the 0,parent parent is 0 ,how we will get it is passed to arguments




We start DFS from vertex 0 by calling dfs(0, -1, graph, visited). 
Here, 0 is the starting vertex, and -1 represents its parent because it has no parent. 
We mark vertex 0 as visited. Its neighbors are [1, 2]. First, we encounter vertex 1, 
which is not visited, so we call dfs(1, 0, graph, visited). Here, 1 is the current vertex, 
and 0 is its parent because we reached 1 from 0.

Inside dfs(1, 0), we mark vertex 1 as visited. Its neighbors are [0, 2]. First, 
we encounter vertex 0, which is already visited. Now we check next != parent. Here, 
next = 0 and parent = 0, so the condition becomes 0 != 0, which is false. We don't 
detect a cycle because vertex 0 is simply the parent of vertex 1; we are just looking 
back at the edge through which we arrived.

Next, we encounter vertex 2, which is not visited, so we call dfs(2, 1, graph, visited). 
Inside this call, we mark vertex 2 as visited. Its neighbors are [0, 1]. First, 
we encounter vertex 0, which is already visited. Now we check next != parent. 
Here, next = 0 and parent = 1, so the condition becomes 0 != 1, which is true. 
This means we have found an already visited vertex that is not the parent of our current vertex. 
efore, a cycle exists: 0 → 1 → 2 → 0.



[0,-1,g,v]
v=[t,f,f]
0->[1,2]

pass[1,0,g,v]  
v=[t,t,f]
1->[0,2]

0 Already visited
Check else condition 0 != parent(0) both are equal not returened anything

2 Not visited 
dfs(2,1,g,v)

pass[2,1,g,v]
v-[t,t,t]
2-[1,0]

check 1 already visted,In else condition both are equal
check 0 aready visited, In else condition both are diff 0 != 1 so return true 

This true will be returend back to 1 where we done dfs it goback to this [2 Not visited dfs(2,1,g,v)]

*/


import java.util.*;
class cycleDetector{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int V=sc.nextInt();
	    int E=sc.nextInt();
	    ArrayList<ArrayList<Integer>>graph=new ArrayList<>();
	    for(int i=0;i<V;i++){
	        graph.add(new ArrayList<>());
	    }
	    
	    for(int i=0;i<E;i++){
	        int v=sc.nextInt();
	        int u=sc.nextInt();
	        graph.get(v).add(u);
	        graph.get(u).add(v);
	    }
	   
	    boolean[] visited=new boolean[V];
	    System.out.println(cycleExist(0,-1,graph,visited));
	    
	}
	public static boolean cycleExist(int start,int parent,ArrayList<ArrayList<Integer>>graph,boolean[] visited){
	   visited[start]=true;
	   
	   for(int next:graph.get(start)){
	       if(!visited[next]){
	           if(cycleExist(next,start,graph,visited)){
	               return true;
	           }
	       }
	       else if(next != parent){
	           return true;
	       }
	   }
	   return false;
	}
}
