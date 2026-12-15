import java.util.*;
class Main
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    int m=sc.nextInt();
	    int[][] arr=new int[n][m];
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            arr[i][j]=sc.nextInt();
	        }
	    }
	    
	    System.out.println(Arrays.deepToString(leetcodeStreak(arr)));
	}
	public static int[][] leetcodeStreak(int[][] arr){
	    int n=arr.length;
	    int m=arr[0].length;
	    List<int[]>list=new ArrayList<>();
	    boolean[][] visited=new boolean[n][m];
	    for(int i=0;i<n;i++){
	        for(int j=0;j<m;j++){
	            if(arr[i][j] == 1 && !visited[i][j]){
	                helper(visited,arr,i,j,list);
	            }
	        }
	    }
	    return list.toArray(new int[list.size()][]);
	}
	public static void helper(boolean[][] visited,int[][] arr,int i,int j,List<int[]>list){
	    Queue<int[]>q=new LinkedList<>();
	    int n=arr.length;
	    int m=arr[0].length;
	    int[] dr={-1,1,0,0};
	    int[] dc={0,0,-1,1};
	    int sr=i;
	    int sc=j;
	    q.add(new int[]{i,j});
	    int maxr=i;
	    int maxc=j;
	    while(!q.isEmpty()){
	        int[] node=q.poll();
	        int row=node[0];
	        int col=node[1];
	        for(int k=0;k<4;k++){
	            int rw=row + dr[k];
	            int cl=col + dc[k];
	            if(rw >=0 && rw < n && cl >= 0 && cl < m){
	                if(!visited[rw][cl] && arr[rw][cl] == 1 ){
	                    visited[rw][cl]=true;
	                    q.add(new int[]{rw,cl});
	                    maxr=Math.max(maxr,rw);
	                    maxc=Math.max(maxc,cl);
	                }
	            }
	        }
	    }
	    
	    list.add(new int[]{sr,sc,maxr,maxc});
	    
	}
}