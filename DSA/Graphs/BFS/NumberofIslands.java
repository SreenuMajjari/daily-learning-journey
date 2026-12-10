

/*
Number of Islands – LeetCode 200 (BFS)
1. Use two nested loops to traverse the entire grid.
2. If grid[i][j] == 1, increment the island count.
3. Create a queue and add the current cell to it.
4. Mark the visited land cell as 2 to avoid revisiting it.
5. Use BFS to explore all four neighboring directions. If a neighbor is 1, mark it 2 and add it to the queue.
6. Repeat until the entire grid is traversed. The final count gives the number of islands.
Complexity:
- Time: \(O(n \times m)\)
- Space: \(O(n \times m)\) in the worst case.
Key concept: Every time we find a new unvisited land cell, we discover a new island. BFS explores the entire island before scanning for the next one.
*/
import java.util.*;
public class NumberofIslands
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
	    int count=0;
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            
	            if(grid[i][j]==1){
	                count++;
	                bfs(grid,i,j);
	            }
	        }
	    }
	    return count;
	    
	    
	}
	public static void bfs(int[][] grid,int row,int col){
	    int n=grid.length;
	    int m=grid[0].length;
	    if(row < 0 || col < 0 || row >= grid.length || col >= grid[0].length || grid[row][col] !=1){
	        return;
	    }
	    Queue<int[]>q=new LinkedList<>();
	    grid[row][col]=2;
	    q.add(new int[]{row,col});
	    int[] dr={1,-1,0,0};
	    int[] dc={0,0,-1,1};
	    while(!q.isEmpty()){
	        
	            int[] node=q.poll();
	            int row1=node[0];
	            int col1=node[1];
	                for(int i=0;i<4;i++){
	                int nr = row1 + dr[i];
	                int nc = col1 + dc[i];
	                if(nr >= 0 && nr < n && nc >=0 && nc <m){
	                    if(grid[nr][nc] == 1){
	                        grid[nr][nc]=2;
	                        q.add(new int[]{nr,nc});
	                    }
	                    
	                }
	            }
	        
	    }
	    
	}
}