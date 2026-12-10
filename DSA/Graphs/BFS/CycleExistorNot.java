// Cycle Detected or not 
/*
Here checking for only connected node only
In this we should main the parent of the curr node 
and also if we visited or not.
If visited check curr value == parent of curr then we declare 
it contains the cycle else no cycle
*/
import java.util.*;
public class CycleExistorNot
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int V=sc.nextInt();
	    int E=sc.nextInt();
	    ArrayList<ArrayList<Integer>>graph=new ArrayList<>();
	    for(int i=0;i<V;i++){
	        graph.add(new ArrayList<>());
	    }
	    for(int i=0;i<E;i++){
	        int u=sc.nextInt();
	        int v=sc.nextInt();
	        graph.get(u).add(v);
	        graph.get(v).add(u);
	    }
	    int src=sc.nextInt();
	    System.out.println(cycleExistsOrNot(graph,V,src));
	    
	}
	public static boolean cycleExistsOrNot(ArrayList<ArrayList<Integer>>graph,int V,int src){
	    Queue<Integer>q=new LinkedList<>();
	    q.add(src);
	    int[] parent=new int[V];
	    boolean[] visited=new boolean[V];
	    visited[src]=true;
	    parent[src]=src;
	    while(!q.isEmpty()){
	        int node=q.poll();
	        for(int x:graph.get(node)){
	            if(!visited[x]){
	                visited[x]=true;
	                parent[x]=node;
	                q.add(x);
	            }
	            else if(x != parent[node]){
	                return true;
	            }
	        }
	    }
	    return false;
	}
}


/*
This is disconnected node 
when we have disconnected node in the grahs check in
the both graph. whether cycle exist or not
*/



/*
Here checking the disconnected nodes also separately
*/

// import java.util.*;
// class Main{
//     public static void main(String args[]){
//         Scanner sc=new Scanner(System.in);
//         int V=sc.nextInt();
//         int E=sc.nextInt();
//         ArrayList<ArrayList<Integer>>graph=new ArrayList<>();
//         for(int i=0;i<V;i++){
//             graph.add(new ArrayList<>());
//         }
//         for(int i=0;i<E;i++){
//             int u=sc.nextInt();
//             int v=sc.nextInt();
//             graph.get(u).add(v);
//             graph.get(v).add(u);
//         }
//         boolean[] visited=new boolean[V];
//         for(int i=0;i<V;i++){
//             if(!visited[i]){
//                 boolean visit=cycleOrNot(graph,V,visited);
//                 if(visit){
//                     System.out.println("Cycle Exists");
//                     return;
//                 }
//             }
//         }
//         System.out.println("Not Exists.");
//     }
//     public static boolean cycleOrNot(ArrayList<ArrayList<Integer>>graph,int V,boolean[] visited){
//         Queue<Integer>q=new LinkedList<>();
//         q.offer(0);
//         int[] parent=new int[V];
//         parent[0]=0;
//         while(!q.isEmpty()){
//             int node=q.poll();
//             for(int x:graph.get(node)){
//                 if(!visited[x]){
//                     visited[x]=true;
//                     parent[x]=node;
//                     q.add(x);
                    
//                 }
//                 else if(x != parent[x]){
//                     return true;
//                 }
//             }
//         }
//         return false;
//     }
    
// }

