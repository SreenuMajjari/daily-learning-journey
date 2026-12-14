// Cycle Present or not In Directed Graph 
import java.util.*;
class directcycleDetector{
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
	    }
	   
	    boolean[] visited=new boolean[V];
	    boolean[] pathVisited=new boolean[V];
	    System.out.println(cycleExist(0,graph,visited,pathVisited));
	    
	}
	public static boolean cycleExist(int start,ArrayList<ArrayList<Integer>>graph,boolean[] visited,boolean[] pathVisited){
	   visited[start]=true;
	   pathVisited[start]=true;
	   for(int next:graph.get(start)){
	       if(!visited[next]){
	           if(cycleExist(next,graph,visited,pathVisited)){
	               return true;
	           }
	       }
	       else if(pathVisited[next]){
	           return true;
	       }
	   }
	   pathVisited[start]=false;
	   return false;
	}
}