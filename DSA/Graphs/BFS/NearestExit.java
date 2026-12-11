
/*
LeetCode 1926 – Nearest Exit from Entrance in Maze (Medium)
Approach: BFS (Breadth-First Search)
- '.' represents an empty cell, and '+' represents a wall.
- Start BFS from the given entrance and add it to the queue.
- Mark the entrance as visited using '+' to avoid revisiting it.
- Process the queue level by level. Each level represents one step.
- Visit only valid neighboring cells containing '.', mark them visited, and add them to the queue.
- If a newly visited cell is on the boundary, return the current step count.
- The entrance itself cannot be considered an exit, even if it is on the boundary.
- If no exit is reachable, return -1.
*/


import java.util.*;
class Main{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int m=sc.nextInt();
        char [][] grid=new char[n][m];
        for(int i=0;i<n;i++){
            for(int j=0;j<m;j++){
                grid[i][j]=sc.next().charAt(0);
            }
        }
        int k=sc.nextInt();
        int[] entrance=new int[k];
        for(int i=0;i<2;i++){
            entrance[i]=sc.nextInt();
        }
        System.out.println(nearestExist(grid,entrance));
    }
    public static int nearestExist(char[][] grid,int[] en){
        int n=grid.length;
        int m=grid[0].length;
        
        
        Queue<int[]>q=new LinkedList<>();
        q.add(new int[]{en[0],en[1]});
        grid[en[0]][en[1]]='+';
        
        
        
        int[] dr={-1,1,0,0};
        int[] dc={0,0,1,-1};
        int ct=0;
        while(!q.isEmpty()){
            int size=q.size();
            ct++;
            for(int j=0;j<size;j++){
                int[] node=q.poll();
                int rw=node[0];
                int cl=node[1];
                for(int i=0;i<4;i++){
                    int nr=rw + dr[i];
                    int nc=cl + dc[i];
                    if(nr >=0 && nr < n && nc >= 0 && nc < m){
                        if(grid[nr][nc] == '.'){
                            q.add(new int[]{nr,nc});
                            grid[nr][nc]='+';
                            if(nr == 0 || nr == n -1 || nc == 0 || nc == m-1){
                                return ct;
                            }
                        }
                    }
                }
            }
            
        }
        return -1;
    }
}


