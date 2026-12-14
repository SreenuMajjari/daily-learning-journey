// Alien Dictionary Leetcode 269 
import java.util.*;
class AlienDictionary
{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    sc.nextLine();
	    String[] arr=new String[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.next();
	    }
	    int k=sc.nextInt();
	    System.out.println(findOrders(arr,k));
	    
	}
	public static String findOrders(String[] s,int k){
	    ArrayList<ArrayList<Integer>>graph=new ArrayList<>();
	    for(int i=0;i<k;i++){
	        graph.add(new ArrayList<>());
	    }
	    int[] indegree=new int[k];
	    for(int i=0;i<s.length-1;i++){
	        String word=s[i];
	        String next=s[i+1];
	        if(word.length() > next.length()){
	            continue;
	        }
	        int j=0;
	        int len=Math.min(word.length(),next.length());
	        while(j < len ){
	            if(word.charAt(j) != next.charAt(j)){
	                int asc=word.charAt(j) - 'a';
	                int asc1=next.charAt(j)-'a';
	                graph.get(asc).add(asc1);
	                indegree[asc1]++;
	                break;
	            }
	            j++;
	        }
	        if(j == len && word.length() > next.length()){
	            return "";
	        }
	    }
	    Queue<Integer>q=new LinkedList<>();
	    for(int i=0;i<k;i++){
	        if(indegree[i]==0){
	            q.add(i);
	        }
	    }
	    StringBuilder sb=new StringBuilder();
	    while(!q.isEmpty()){
	        int node=q.poll();
	        char tem=(char)(node + 'a');
	        sb.append(tem);
	        for(int x:graph.get(node)){
	            indegree[x]--;
	            if(indegree[x] == 0){
	                q.add(x);
	            }
	        }
	    }
	    String ans=sb.toString();
	    if(ans.length() == k){
	        return ans;
	    }
	    return "";
	    
	}
}