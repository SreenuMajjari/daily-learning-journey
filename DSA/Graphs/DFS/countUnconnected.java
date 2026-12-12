
// Count How many Unconnectd graph are there?
import java.util.*;
class Main{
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
	    int count=0;
	    for(int i=0;i<V;i++){
	        if(!visited[i]){
	            count++;
	            dfs(i,graph,visited);
	        }
	    }
	    System.out.println(count+" ");
	    
	}
	public static void dfs(int start,ArrayList<ArrayList<Integer>>graph,boolean[] visited){
	   visited[start]=true;
	   for(int next:graph.get(start)){
	       if(visited[next] != true){
	           dfs(next,graph,visited);
	       }
	   }
	}
}
