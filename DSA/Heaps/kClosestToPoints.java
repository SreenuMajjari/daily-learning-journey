
// k closes points to (x,y) co-ordinates
import java.util.*;
class kClosestToPoints{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int[][] arr=new int[n][2];
        for(int i=0;i<n;i++){
            for(int j=0;j<2;j++){
                arr[i][j]=sc.nextInt();
            }
        }
        int k=sc.nextInt();
        int[][] res=kclosestPoints(arr,k);
        System.out.println(Arrays.deepToString(res));
        
    }
    public static int[][] kclosestPoints(int[][] arr,int k){
        PriorityQueue<int[]>pq=new PriorityQueue<>((a,b)->
                                        Integer.compare(
                                            a[0]*a[0]+a[1]*a[1],
                                            b[0]*b[0] + b[1]*b[1]));
        for(int[] x:arr){
            pq.add(new int[]{x[0],x[1]});
        }
        List<int[]>lt=new ArrayList<>();
        while(k > 0){
            lt.add(pq.poll());  
            k--;
        }
        return lt.toArray(new int[0][]);
    }
}
