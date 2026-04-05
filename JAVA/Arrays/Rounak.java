public class Rounak {
    public static void main(String[] args) {
        int[] arr={1,1,1,0,0,0,0,1,0,0};
        int n=arr.length;
        int c1=0;
        int c2=0;
       
        int r=n-1;

        for (int i=0;i<n;i++){
            if (arr[i]==1){
                c1++;
            }
            else if (arr[r]==0){
                r--;
                c2++;
            }
        }
        
        if (c1>c2){
            System.out.println(true);
        }
        else {
            System.out.println(false);
        }



    }
}