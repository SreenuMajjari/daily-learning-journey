
import java.util.*;

class Main {
    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        String s = sc.next();
        String t = sc.next();

        System.out.println(canMakeSubsequence(s, t));

        sc.close();
    }

    public static boolean canMakeSubsequence(String s, String t) {

        int n = s.length();

        int i = 0;
        int k = 0;

        for (int j = 0; j < t.length(); j++) {

            if (k < n && s.charAt(k) == t.charAt(j)) {
                k++;
            }

            k = Math.max(k, i + 1);

            if (i < n && s.charAt(i) == t.charAt(j)) {
                i++;
            }
        }

        return k == n;
    }
}
