

import java.util.*;
public class DistanceOfZerOne{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int m=sc.nextInt();
	    int[][] grid=new int[n][m];
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            grid[i][j]=sc.nextInt();
	        }
	    }
	    int[][] res=zeroOneDistance(grid);
	    for(int i=0;i<res.length;i++){
	        System.out.println(Arrays.toString(res[i]));
	    }
	}
	public static int[][] zeroOneDistance(int[][] grid){
	    int n=grid.length;
	    int m=grid[0].length;
	    Queue<int[]>q=new LinkedList<>();
	    int[][] distance=new int[n][m];
	    for(int[] x:distance){
	        Arrays.fill(x,-1);
	    }
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            if(grid[i][j] == 0){
	                q.add(new int[]{i,j});
	                distance[i][j]=0;
	            }
	        }
	    }
	    int[] r={-1,1,0,0};
	    int[] c={0,0,-1,1};
	    while(!q.isEmpty()){
	        int[] node=q.poll();
	        int row=node[0];
	        int col=node[1];
	        for(int i=0;i<4;i++){
	            int nr=row + r[i];
	            int nc=col + c[i];
	            if(nr >=0 && nr < n && nc >=0 && nc <m){
	                if(distance[nr][nc] == -1){
	                    distance[nr][nc]=distance[row][col]+1;
	                    q.add(new int[]{nr,nc});
	                }
	            }
	        }
	    }
	    return distance;
	}
}