/*
Finding the shortest rounte from the (0,0)
to (n-1,m-1)
Using BFS

Steps:-
we have several possibilities lft,right,up,down,also diagonal four sides
adding the first 0,0 in q then checking 8 possibilties

*/
import java.util.*;
class shortestPathInGrid{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int[][] graph=new int[n][n];
        for(int i=0;i<n;i++){
            for(int j=0;j<n;j++){
                graph[i][j]=sc.nextInt();
            }
        }
        int dis=shortestPathBinaryMatrix(graph);
        System.out.println(dis);
    }
    public static int shortestPathBinaryMatrix(int[][] grid){
        int n=grid.length;
        int m=grid[0].length;
        if(grid[0][0]==1 || grid[n-1][m-1] == 1){
            return -1;
        }
        if(grid.length == 1 && grid[0][0] == 0){
            return 1;
        }
        int[] dr={-1,0,0,1,-1,-1,1,1};
        int[] dc={0,-1,1,0,-1,1,-1,1};
        Queue<int[]>q=new LinkedList<>();
        q.add(new int[]{0,0});
        int[][] distace=new int[n][m];
        for(int[] x:distace){
            Arrays.fill(x,-1);
        }
        distace[0][0]=1;
        
        while(!q.isEmpty()){
            int[] node=q.poll();
            int row=node[0];
            int col=node[1];
            
            if(row == n-1 && col == m-1){
                return distace[row][col];
            }
            for(int i=0;i<4;i++){
                int tr=row + dr[i];
                int tc=col + dc[i];
                    
                if(tr >= 0  && tr < n && tc>=0 && tc <m){
                    if(distace[tr][tc] == -1 && grid[tr][tc] == 0){
                        distace[tr][tc]=distace[row][col] + 1;
                        q.add(new int[]{tr,tc});
                    }
                }
                
              
            }
        }
        return -1;
    }
}