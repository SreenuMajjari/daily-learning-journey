
/*
1. Flood Fill – LeetCode 733 (Easy)
Approach: BFS
1. Store the original color of the starting pixel in num = grid[r][c].
2. Create a queue and add the starting cell (r,c).
3. Change the starting cell to the new color to mark it visited.
4. Remove cells from the queue one by one.
5. Explore all four directions using dr[] and dc[].
6. If a valid neighboring cell has the original color (num), change it to the new color and add it to the queue.
7. Continue until the queue is empty and return the modified grid.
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
        int r=sc.nextInt();
        int c=sc.nextInt();
        int color=sc.nextInt();
        int[][] result=floodFill(grid,r,c,color);
        System.out.println(Arrays.deepToString(result));
    }
    public static int[][] floodFill(int[][] grid,int r,int c,int color){
        int n=grid.length;
        int m=grid[0].length;
        int num=grid[r][c];
        if(color == num){
            return grid;
        }
        
        Queue<int[]>q=new LinkedList<>();
        q.add(new int[]{r,c});
        grid[r][c]=color;
        
        
        int[] dr={-1,1,0,0};
        int[] dc={0,0,1,-1};
        while(!q.isEmpty()){
            int[] node=q.poll();
            int rw=node[0];
            int cl=node[1];
            for(int i=0;i<4;i++){
                int nr=rw + dr[i];
                int nc=cl + dc[i];
                if(nr >=0 && nr < n && nc >= 0 && nc < m){
                    if(grid[nr][nc] == num){
                        q.add(new int[]{nr,nc});
                        grid[nr][nc]=color;
                    }
                }
            }
        }
        return grid;
    }
}

