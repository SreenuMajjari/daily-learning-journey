
// Merge k sorted ArrayList into single ArrayList
import java.util.*;
class mergeKSortedArr{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int[][] arr=new int[n][];
        for(int i=0;i<n;i++){
            int elem=sc.nextInt();
            arr[i]=new int[elem];
            for(int j=0;j<elem;j++){
                arr[i][j]=sc.nextInt();
            }
        }
        int[] res=mergeKSortedList(arr);
        System.out.println(Arrays.toString(res));
        
    }
    public static int[] mergeKSortedList(int[][] arr){
        PriorityQueue<int[]>pq=new PriorityQueue<>((a,b)->
                                        Integer.compare(
                                         a[0],b[0]));
        int total=0;
        for(int[] row:arr){
            total += row.length;
        }
        for(int i=0;i<arr.length;i++){
            if(arr[i].length > 0){
                pq.add(new int[]{arr[i][0],i,0});
            }
        }
        int[] ans=new int[total];
        int in=0;
        while(!pq.isEmpty()){
            int[] node=pq.poll();
            int value=node[0];
            int elePos=node[1];
            int index=node[2];
            ans[in++]=value;
            int nextIndex=index + 1;
            if(nextIndex < arr[elePos].length){
                pq.add(new int[]{arr[elePos][nextIndex],
                                elePos, nextIndex
                });
            }
        }
        return ans;
    }
}