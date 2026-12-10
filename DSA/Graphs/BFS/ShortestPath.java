
// Shortest Path from Source to Destination Source is starting and Destination is last 
import java.util.*;
public class ShortestPath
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
	    System.out.println(BFS(graph,V));
	}
	public static int BFS(ArrayList<ArrayList<Integer>>graph,int V){
	    int[] distance=new int[V];
	    Arrays.fill(distance,-1);
	    Queue<Integer>q=new LinkedList<>();
	    q.offer(0);
	    distance[0]=0;
	    while(!q.isEmpty()){
	        int node = q.poll();
	        for(int x : graph.get(node)){
	            if(distance[x] == -1){
	                distance[x] = distance[node] + 1;
	                q.add(x);
					
	            }
	        }
	    }
	    return distance[V-1];
	}
}


