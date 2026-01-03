import 'dart:io';
import 'dart:math';

int minCoins(List<int> coins, int amount) {
  // dp[i] = minimum coins required to make amount i
  List<int> dp = List.filled(amount + 1, amount + 1);
  dp[0] = 0;

  for (int i = 1; i <= amount; i++) {
    for (int coin in coins) {
      if (i - coin >= 0) {
        dp[i] = min(dp[i], dp[i - coin] + 1);
      }
    }
  }

  return dp[amount] > amount ? -1 : dp[amount];
}

void main() {
  print(" Minimum Coin Change Program");

  stdout.write("Enter coin denominations (space-separated): ");
  List<int> coins =
      stdin.readLineSync()!.split(' ').map(int.parse).toList();

  stdout.write("Enter the amount: ");
  int amount = int.parse(stdin.readLineSync()!);

  int result = minCoins(coins, amount);

  if (result == -1) {
    print("❌ It is not possible to make the amount with given coins.");
  } else {
    print("✅ Minimum number of coins required: $result");
  }
}
