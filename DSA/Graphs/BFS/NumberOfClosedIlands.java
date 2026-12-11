/*
Number of Closed Islands – LeetCode 1254 (BFS)
1. Use two nested loops to traverse the entire grid.
2. If grid[i][j] == 0, we have found a new island. Start BFS from that cell.
3. Create a queue, add the starting cell, and mark it visited by changing 0 to 1.
4. Initialize boolean isClosed = true.
5. Process every cell in the queue. If any land cell touches the boundary (row == 0, col == 0, row == n-1, or col == m-1), set isClosed = false.
6. Explore all four directions. If a valid neighboring cell contains 0, mark it 1 and add it to the queue.
7. Continue BFS until the entire island is explored.
8. After BFS finishes, if isClosed == true, increment the island count.
*/

import java.util.*;
class Main{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int m=sc.nextInt();
        int[][] grid=new int[n][m];
        for(int i=0;i<n;i++){
            for(int j=0;j<m;j++){
                grid[i][j]=sc.nextInt();
            }
        }
        int result=NumberOfClosedIlands(grid);
        System.out.println(result);
    }
    public static int NumberOfClosedIlands(int[][] grid){
        int n=grid.length;
        int m=grid[0].length;
        int count=0;
        for(int i=0;i<n;i++){
            for(int j=0;j<m;j++){
                if(grid[i][j]==0){
                    boolean res=bfs(grid,i,j);
                    if(res){
                        count++;
                    }
                }
            }
        }
        return count;
    }
    public static boolean bfs(int[][] grid,int row,int col){
        int n=grid.length;
        int m=grid[0].length;
        if(row == 0 || col == 0 || row == n -1 || col == m-1){
            return false;
        }
        
        
        int[] dr={-1,1,0,0};
        int[] dc={0,0,1,-1};
        
        Queue<int[]>q=new LinkedList<>();
        q.add(new int[]{row,col});
        grid[row][col]=1;
        
        while(!q.isEmpty()){
            int[] node=q.poll();
            int r=node[0];
            int c=node[1];
            for(int i=0;i<4;i++){
                int nr=r + dr[i];
                int nc=c + dc[i];
                if(nr >=0 && nr < n && nc >=0 && nc < m){
                    if(grid[nr][nc]==0){
                        q.add(new int[]{nr,nc});
                        grid[nr][nc]=1;
                    }
                }
            }
        }
        return true;
    }
}
