
// Top k Frequent Elements 
import java.util.*;
class topKFreqEle{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int[] arr=new int[n];
        for(int i=0;i<n;i++){
            arr[i]=sc.nextInt();
        }
        int k=sc.nextInt();
        int[] arr1=topKElements(arr,k);
        System.out.println(Arrays.toString(arr1));
    }
    public static int[] topKElements(int[] arr,int k){
        Map<Integer,Integer>map=new HashMap<>();
        for(int x:arr){
            map.put(x,map.getOrDefault(x,0)+ 1);
        }
        //PriorityQueue<int[]>pq=new PriorityQueue<>((a,b)->Integer.compare(b[1],a[1]));
        PriorityQueue<int[]>pq=new PriorityQueue<>((a,b)->{
            if(a[1] != b[1]){
                return Integer.compare(b[1],a[1]);
            }
            return Integer.compare(a[0],b[0]);
        });
        for(int key:map.keySet()){
            pq.add(new int[]{key,map.get(key)});
        }
        int[] res=new int[k];
        for(int i=0;i<k;i++){
            int[] pair=pq.poll();
            res[i]=pair[0];
        }
        return res;
        
    }
}

