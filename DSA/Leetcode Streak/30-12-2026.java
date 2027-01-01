// 2053. Kth Distinct String in an Array
import java.util.*;
class Main{
	public static void main(String[] args) {
	    Scanner sc=new Scanner(System.in);
	    int n=sc.nextInt();
	    sc.nextLine();
	    String[] arr=new String[n];
	    for(int i=0;i<n;i++){
	        arr[i]=sc.nextLine();
	    }
	   
	    int k=sc.nextInt();
	    System.out.println(kthDistinct(arr,k));
	}
	public static String kthDistinct(String[] arr,int k){
	    Map<String,Integer>map=new LinkedHashMap<>();
        for(int i=0;i<arr.length;i++){
            map.put(arr[i],map.getOrDefault(arr[i],0) + 1);
        }
        for(String x:map.keySet()){
            if(map.get(x) == 1 && k == 1){
                return x;
            }
            else if(map.get(x) == 1 && k > 1){
                k--;
            }
        }
        return "";
	}
}