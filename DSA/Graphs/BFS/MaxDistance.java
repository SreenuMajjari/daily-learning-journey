// Leetcode 1162
import java.util.*;
public class MaxDistance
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
	    System.out.println(maxDistance(op));
	}
	public static int maxDistance(int[][] grid){
	    int n=grid.length;
	    int m=grid[0].length;
	    int[][] dis=new int[n][m];
	    for(int[] x:dis){
	        Arrays.fill(x,-1);
	    }
	    Queue<int[]>q=new LinkedList<>();
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            if(grid[i][j]==1){
	                q.add(new int[]{i,j});
	                dis[i][j]=0;
	            }
	        }
	    }
	    int[] dr={-1,1,0,0};
	    int[] dc={0,0,-1,1};
	    int max=-1;
	    while(!q.isEmpty()){
	        int[] node=q.poll();
	        int row=node[0];
	        int col=node[1];
	        
	        for(int i=0;i<4;i++){
	            int nr=row + dr[i];
	            int nc=col + dc[i];
	            
	            if(nr >=0 && nr < n && nc >= 0 && nc < m && dis[nr][nc] == -1){
	                q.add(new int[]{nr,nc});
	                dis[nr][nc]=dis[row][col]+1;
	                max=Math.max(max,dis[nr][nc]);
	            }
	        }
	    }
	    return max;
	}
}
