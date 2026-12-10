
/*
Shortest Bridge — LeetCode 934
1. Pattern: DFS + BFS.
2. Use DFS to find the first island and mark all its cells as 2.
3. Insert all cells of the first island into the BFS queue.
4. Use BFS to explore four directions; mark visited water cells (0) as 2 and add them to the queue.
5. When BFS reaches the second island (1), return the current BFS level (number of water cells flipped).
6. Time: O(n²), Space: O(n²).
*/

import java.util.*;
public class ShortestBridge
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int m=sc.nextInt();
	    int[][] op=new int[n][m];
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            op[i][j]=sc.nextInt();
	        }
	    }
	    System.out.println(shortestBridge(op));
	}
	public static int shortestBridge(int[][] grid){
	    int n=grid.length;
	    int m=grid[0].length;
	    Queue<int[]>q=new LinkedList<>();
	    outer:
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            if(grid[i][j]==1){
	                dfs(grid,i,j,q);
	                break outer;
	            }
	        }
	    }
	    int[] dr={1,-1,0,0};
	    int[] dc={0,0,-1,1};
	    int count=0;
	    while(!q.isEmpty()){
	        int size=q.size();
	        
	        for(int i=0;i<size;i++){
	            int node[]=q.poll();
	            int row=node[0];
	            int col=node[1];
	        
	            for(int j=0;j<4;j++){
	                int nr=row + dr[j];
	                int nc = col + dc[j];
	                if(nr >=0 && nr < n && nc >= 0 && nc < m){
	                    if(grid[nr][nc] == 2){
	                        continue;
	                    }
	                    else if(grid[nr][nc] ==0){
	                        grid[nr][nc]=2;
	                        q.add(new int[]{nr,nc});
	                    }
	                    else{
	                        return count;
	                    }
	                }
	                
	            }
	        }
	        count++;
	        
	    }
	    return -1;
	    
	    
	}
	public static void dfs(int[][] grid,int row,int col,Queue<int[]>q){
	    if(row < 0 || col < 0 || row >= grid.length || col >= grid[0].length || grid[row][col] !=1){
	        return;
	    }
	    grid[row][col]=2;
	    q.add(new int[]{row,col});
	    int[] dr={1,-1,0,0};
	    int[] dc={0,0,-1,1};
	    for(int i=0;i<4;i++){
	        int nr = row + dr[i];
	        int nc = col + dc[i];
	        dfs(grid,nr,nc,q);
	    }
	    
	}
}

