
/* printing shortest path 
This pattern store the parent of the child then go thorugh the destination
and store those in the array then reverse an array.

Simply we can we forward store the parent for the child
*/

import java.util.*;
public class ShortestPath2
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
	    int des=sc.nextInt();
	    for(int i=0;i<V;i++){
	        System.out.println(i+"->"+graph.get(i));
	    }
	    System.out.println(BFS(graph,V,src,des));
	}
	public static ArrayList<Integer> BFS(ArrayList<ArrayList<Integer>>graph,int V,int src,int des){
	    int[] parent=new int[V];
	    Arrays.fill(parent,-1);
	    Queue<Integer>q=new LinkedList<>();
	    q.add(src);
	    parent[src]=src;
	    while(!q.isEmpty()){
	        int node=q.poll();
	        for(int x:graph.get(node)){
	            if(parent[x] == -1){
	                parent[x]=node;
	                q.add(x);
	            }
	        }
	    }
	    ArrayList<Integer>path=new ArrayList<>();
	    if(parent[des]==-1){
	        return path;
	    }
	    int curr=des;
	    while(curr != src){
	        path.add(curr);
	        curr = parent[curr];
	    }
	    path.add(src);
	    Collections.reverse(path);
	    return path;
	    
	}
}
