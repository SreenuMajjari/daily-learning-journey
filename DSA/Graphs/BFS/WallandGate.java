
// Leetcode 1162
/*
1. Pattern: Multi-Source BFS.
2. Insert all gate cells (0) into the queue initially.
3. Use four-direction movement (Up, Down, Left, Right).
4. Visit only empty rooms (Integer.MAX_VALUE); skip walls (-1).
5. Update each empty room with current cell distance + 1 and add it to the queue.
6. Time: O(m × n), Space: O(m × n).
*/
import java.util.*;
public class WallandGate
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
	    System.out.println(Arrays.deepToString(wall(op)));
	}
	public static int[][] wall(int[][] grid){
	    int n=grid.length;
	    int m=grid[0].length;
	    int[][] dis=new int[n][m];
	    for(int[] x:dis){
	        Arrays.fill(x,-1);
	    }
	    Queue<int[]>q=new LinkedList<>();
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            if(grid[i][j]==0){
	                q.add(new int[]{i,j});
	                dis[i][j]=0;
	            }
	        }
	    }
	    int[] dr={-1,1,0,0};
	    int[] dc={0,0,-1,1};
	    
	    while(!q.isEmpty()){
	        int[] node=q.poll();
	        int row=node[0];
	        int col=node[1];
	        
	        for(int i=0;i<4;i++){
	            int nr=row + dr[i];
	            int nc=col + dc[i];
	            
	            if(nr >=0 && nr < n && nc >= 0 && nc < m && grid[nr][nc] == 2147483647
	            && dis[nr][nc] == -1){
	                q.add(new int[]{nr,nc});
	                dis[nr][nc]=dis[row][col]+1;
	            }
	        }
	    }
	    return dis;
	}
}
