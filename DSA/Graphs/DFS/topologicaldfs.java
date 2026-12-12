
/*
Topological Sorting means 
Tological Sort is a linear ordering of vertices in a Directed acyclic gragh
Example:-
Want to learn graph

1-Learn java basic
2-Leran oops
3-Learn Collection
4-Graph
we can't learn graph directly first we should learn java basics,then oops,then collection and last graph.
*/
import java.util.*;
class topologicaldfs{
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
	    Stack<Integer>st=new Stack<>();
	    topologicalSort(0,graph,visited,st);
	    while(!st.isEmpty()){
	        System.out.print(st.pop()+" ");
	    }
	    
	}
	public static void topologicalSort(int start,ArrayList<ArrayList<Integer>>graph,boolean[] visited,Stack<Integer>st){
	   visited[start]=true;
	   
	   for(int next:graph.get(start)){
	       if(!visited[next]){
	           topologicalSort(next,graph,visited,st);
	       }
	       
	   }
	   st.push(start);
	}
}
