
/*
Leetcode 767 Reorganize String
1. Count frequencies: Use a HashMap to store each character and its frequency.
2. Build Max Heap: Insert each distinct character into a PriorityQueue, ordering characters by descending frequency.
3. Select a character: Poll the character with the highest frequency, append it to StringBuilder, and decrease its frequency.
4. Prevent adjacent duplicates: Keep the previously selected character outside the heap. Reinsert it only after selecting a different character, if its remaining frequency is greater than zero.
5. Check the result: If sb.length() != s.length(), return "". Otherwise, return sb.toString().
*/

import java.util.*;
class reOrganize{
    public static void main(String args[]){
        Scanner sc=new Scanner(System.in);
        String s=sc.nextLine();
        System.out.println(reOrganize(s));
    }
    public static String reOrganize(String s){
        int n=s.length();
        Map<Character,Integer>map=new HashMap<>();
        for(int i=0;i<n;i++){
            map.put(s.charAt(i),map.getOrDefault(s.charAt(i),0)+ 1);
        }
        PriorityQueue<Character>pq=new PriorityQueue<>((a,b) ->Integer.compare(map.get(b),map.get(a)));
        for(Map.Entry<Character,Integer>entry:map.entrySet()){
            pq.add(entry.getKey());
        }
        StringBuilder sb=new StringBuilder();
        Character prev=null;
        int prevFre=0;
        while(!pq.isEmpty()){
            char curr=pq.poll();
            sb.append(curr);
            map.put(curr,map.get(curr)-1);
            if(prev != null && prevFre > 0){
                pq.add(prev);
            }
            prev=curr;
            prevFre=map.get(curr);
        }
        String res=sb.toString();
        return res.length() == n ? res : "";
    
        
    }
}