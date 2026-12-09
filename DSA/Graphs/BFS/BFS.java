// BFS with Connected graph
import java.util.*;
public class BFS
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
	    BFS(graph,V,E);
	    
	}
	public static void BFS(ArrayList<ArrayList<Integer>>graph,int V,int E){
	    boolean[] visited=new boolean[V];
	    Queue<Integer>q=new LinkedList<>();
	    q.offer(0);
	    visited[0]=true;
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