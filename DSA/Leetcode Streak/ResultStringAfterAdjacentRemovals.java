import java.util.*;
class ResultStringAfterAdjacentRemovals{
    public static void main(String[] args) {
        Scanner sc=new Scanner(System.in);
        String s=sc.nextLine();
        System.out.println(resultingString(s));
    }
    public static String resultingString(String s) {
        Stack<Character>st=new Stack<>();
        int len=s.length();
        for(int i=0;i<len;i++){
            if(st.isEmpty()){
                st.push(s.charAt(i));
            }
            else{
                char curr1=s.charAt(i);
                char prev1=st.peek();
                if(curr1 == 'a' && prev1 == 'z' || curr1 == 'z' && prev1 == 'a'){
                    st.pop();
                    continue;
                }

                int curr=(int) s.charAt(i);
                int prev=(int) st.peek();
                int res=Math.abs(curr-prev);
                if(res==1){
                    st.pop();
                }
                else{
                    st.push(s.charAt(i));
                }
            }
        }
        StringBuilder sb=new StringBuilder();
        for(int i=0;i<st.size();i++){
            sb.append(st.get(i));
        }
        return sb.toString();        
    }
}