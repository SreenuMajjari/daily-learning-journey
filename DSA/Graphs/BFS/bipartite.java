
/*
Checking By A bipartite graph (also called a bigraph) is a graph whose 
vertices can be split into two separate groups so that every edge connects 
a vertex in one group to a vertex in the other, with no edges connecting 
vertices within the same group.
*/

import java.util.*;
class bipartite{
    public static void main(String args[]){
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
        System.out.println(isBipartite(graph,V));
    }
    public static boolean isBipartite(ArrayList<ArrayList<Integer>>graph,int V){
        int[] color=new int[V];
        Arrays.fill(color,-1);
        Queue<Integer>q=new LinkedList<>();
        q.add(0);
        color[0]=0;
        while(!q.isEmpty()){
            int node=q.poll();
            for(int x:graph.get(node)){
                if(color[x] == -1){
                    q.add(x);
                    color[x]=1-color[node];
                }
                else if(color[x] == color[node]){
                    return false;
                }
            }
        }
        return true;
    }
}

