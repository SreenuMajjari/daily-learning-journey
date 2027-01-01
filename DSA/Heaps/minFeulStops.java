/*
leetcode;- 871
Minimum Number of Refueling Stops — 5 Steps
1. Create a Max Heap: Store stations as {position, fuel} and prioritize the station with the highest fuel.

2. Initialize variables: Set reach = startFuel and stops = 0.

3. Process stations: Use a for loop to visit stations in increasing order of position. Before reaching each station, check whether reach is sufficient.

4. Refuel when necessary: If reach is less than the next station's position, poll the Max Heap, add its fuel to reach, and increment stops. If the heap is empty, return -1. Once the station is reachable, add it to the heap.

5. Reach the target: After processing all stations, keep refueling from the Max Heap until reach >= target. If the heap becomes empty, return -1; otherwise, return stops.
*/
import java.util.*;
class minFeulStops{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        int target=sc.nextInt();
        int startfuel=sc.nextInt();
        int n=sc.nextInt();
        int[][] stations=new int[n][2];
        for(int i=0;i<n;i++){
            for(int j=0;j<2;j++){
                stations[i][j]=sc.nextInt();
            }
        }
        System.out.println(minFuelStops(target,startfuel,stations));
    }
    public static int minFuelStops(int target,int startfuel,int[][] stations){
        PriorityQueue<int[]>maxHeap=new PriorityQueue<>(
            (a,b)->Integer.compare(b[1],a[1]));
        int reach=startfuel;
        int stop=0;
        for(int i=0;i<stations.length;i++){
            while(reach < stations[i][0]){
                if(maxHeap.isEmpty()){
                    return -1;
                }
                reach += maxHeap.peek()[1];
                stop++;
                maxHeap.poll();
            }
            maxHeap.add(stations[i]);
        }
        
        while(reach < target){
            if(maxHeap.isEmpty()){
                return -1;
            }
            reach += maxHeap.peek()[1];
            stop++;
            maxHeap.poll();
        }
        return stop;
    }
}
