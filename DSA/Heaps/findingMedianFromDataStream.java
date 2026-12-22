
/*
Leetcode 295
4-step approach
1. Create two heaps: Max Heap (pq1) to store the smaller half and Min Heap (pq) to store the larger half.
2. Insert elements: Add the new number to the appropriate heap. In your current implementation, you insert into pq1 first.
3. Balance and maintain order:
   - Ensure pq1.size() is equal to pq.size() or one greater.
   - If pq1.peek() > pq.peek(), swap both heap tops.
4. Find the median:
   - If total elements are odd, return pq1.peek().
   - If total elements are even, return (pq1.peek() + pq.peek()) / 2.0.
*/


import java.util.*;
class MedianFinder {
    PriorityQueue<Double>pq=new PriorityQueue<>();
    PriorityQueue<Double>pq1=new PriorityQueue<>(Collections.reverseOrder());
    public MedianFinder() {
        
    }
    
    public void addNum(int num) {
        pq1.add((double)num);
        while(pq1.size() > pq.size() + 1){
            pq.add(pq1.poll());
        }
        while(pq.size() > pq1.size()){
            pq1.add(pq.poll());
        }
        if(!pq.isEmpty() && !pq1.isEmpty() && pq1.peek() > pq.peek()){
            double a = pq.poll();
            double b = pq1.poll();

            pq.add(b);
            pq1.add(a);
        }
    }
    
    public double findMedian() {
        if((pq.size() + pq1.size())%2==0){
            return ((double)pq.peek() + pq1.peek())/2.0;
        }
        else{
            return pq1.peek();
        }
    }
}

class findingMedianFromDataStream {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        MedianFinder obj =null;
        int n = sc.nextInt();
        List<Double>list=new ArrayList<>();
        for (int i = 0; i < n; i++) {
            int num = sc.nextInt();
            if(num == 1){
                obj=new MedianFinder();
            }
            else if(num == 2){
                int value=sc.nextInt();
                obj.addNum(value);
            }
            else{
                list.add(obj.findMedian());
            }
        }
        System.out.println(list);
    }
}