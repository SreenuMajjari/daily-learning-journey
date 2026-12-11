
/*
Leetcode 1293
Key concepts to remember
1. Queue stores {row, col, obstaclesUsed}.
2. Use visited[row][col][obstaclesUsed].
3. Increase obstacle count when entering a cell containing 1.
4. Never enqueue a state that uses more than k eliminations.
5. Process BFS level by level to find the shortest path.
*/

import java.util.*;
class Main{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int m=sc.nextInt();
        int [][] grid=new int[n][m];
        for(int i=0;i<n;i++){
            for(int j=0;j<m;j++){
                grid[i][j]=sc.nextInt();
            }
        }
        int k=sc.nextInt();
        System.out.println(shortestPath(grid,k));
    }
    public static int shortestPath(int[][] grid,int k){
        int n=grid.length;
        int m=grid[0].length;
        if(grid[0][0] == 1){
            k--;
        }
        if(k < 0){
            return -1;
        }
        
        Queue<int[]>q=new LinkedList<>();
        q.add(new int[]{0,0,grid[0][0]});
        
        
        
        int[] dr={-1,1,0,0};
        int[] dc={0,0,1,-1};
        boolean[][][] visited=new boolean[n][m][k + 1];
        visited[0][0][0]=true;
        int ct=0;
        while(!q.isEmpty()){
            int size=q.size();
            for(int j=0;j<size;j++){
                int[] node=q.poll();
                int rw=node[0];
                int cl=node[1];
                if(rw == n-1 && cl == m-1){
                    return ct;
                }
                int obj =node[2];
                for(int i=0;i<4;i++){
                    int nr=rw + dr[i];
                    int nc=cl + dc[i];
                    if(nr >=0 && nr < n && nc >= 0 && nc < m){
                        int newObj=obj;
                        if(grid[nr][nc] == 1){
                            newObj++;
                        }
                        if(newObj <= k && !visited[nr][nc][newObj]){
                            q.add(new int[]{nr,nc,newObj});
                            visited[nr][nc][newObj]=true;
                        }
                    }
                }
            }
            ct++;
            
        }
        return -1;
    }
}

