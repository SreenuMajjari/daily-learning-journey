/* BFS with disconnected graph
with the edges are not connected to other pat of the graph then this method we will use.
*/
import java.util.*;
public class BFSWithoutConnected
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
	    for(int i=0;i<V;i++){
	        System.out.println(i+"->"+graph.get(i));
	    }
	    
	    boolean[] visited=new boolean[V];
	    
	    for(int i=0;i<V;i++){
	        if(!visited[i]){
	            BFS(graph,visited,i,V);
	        }
	    }
	}
	public static void BFS(ArrayList<ArrayList<Integer>>graph,boolean[] visited,int index,int V){
	    Queue<Integer>q=new LinkedList<>();
	    q.offer(index);
	    visited[index]=true;
	    while(!q.isEmpty()){
	        int node = q.poll();
	        System.out.print(node+" ");
	        for(int x : graph.get(node)){
	            if(!visited[x]){
	                q.add(x);
	                visited[x]=true;
	            }
	        }
	    }
	    
	}
}