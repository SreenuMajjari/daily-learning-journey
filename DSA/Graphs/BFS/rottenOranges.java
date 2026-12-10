/*
Emplty orange conatins 0
Fresh Orange Conatins 1
Rotten Orange Conatins 2

Convert all fresh oranges into Rotten;- When only neighobors of the Rotten
Now 
2 1 1
0 1 1 
0 1 1

Here 0,0  is Rotten at first covert all neighbors and add coverted into q
2 2 1
0 1 1
0 1 1
Then with  size q convert fresh into rotten
2 2 2 
0 2 1
0 1 1
Here we added 0,2  1,1added into q
Now q size
covert fresh oranges to rotten of the these pairs 0,2  1,1
Here # Steps takes that's answer
*/

import java.util.*;
public class rottenOranges{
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
	    System.out.println(rottenOranges(grid));
	}
	public static int rottenOranges(int[][] grid){
	    int n=grid.length;
	    int m=grid[0].length;
	    Queue<int[]>q=new LinkedList<>();
	    int fresh=0;
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            if(grid[i][j] == 2){
	                q.add(new int[]{i,j});
	            }
	            if(grid[i][j]==1){
	                fresh++;
	            }
	        }
	    }
	    int[] r={-1,1,0,0};
	    int[] c={0,0,-1,1};
	    int ans=0;
	    while(!q.isEmpty()){
	        int size=q.size();
	        boolean check=false;
	        for(int j=0;j<size;j++){
	            int[] node=q.poll();
	            int row=node[0];
	            int col=node[1];
	        
	            for(int i=0;i<4;i++){
	                int nr=row + r[i];
	                int nc=col + c[i];
	            
	                if(nr >=0 && nr<n && nc >=0 && nc <m){
	                    if(grid[nr][nc] == 1){
	                        check=true;
	                        grid[nr][nc]=2;
	                        q.add(new int[]{nr,nc});
	                        fresh--;
	                    }
	                }
	            }
	        }
	        
	        if(check){
	            ans++;
	        }
	    }
	    return fresh != 0 ? -1 :ans; 
	}
}