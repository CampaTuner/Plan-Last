package Leetcode;
import java.util.*;

public class BestTimeToBuyAnsSellStock1 {
    public static int maxProfit(int[] prices) {
        int n = prices.length;

        int buy_price = prices[0];
        int max_profit = 0;

        for (int i = 1; i < n; i++) {
            int sell_price = prices[i];
            int profit = sell_price - buy_price;

            max_profit = Math.max(max_profit, profit);
            buy_price = Math.min(buy_price, sell_price);
        }

        return max_profit;
    }

    public static void main(String[] args) {
        int[] prices = { 7, 1, 5, 3, 6, 4 };
        System.out.println(maxProfit(prices));
    }
}
