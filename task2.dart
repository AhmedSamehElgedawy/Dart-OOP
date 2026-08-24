class BankAccount {
  String? accountNumber;
  String? ownerName;
  double? balance;

  void deposit(double amount) {
    balance = balance! + amount;
  }

  void withdraw(double amount) {
    if (amount <= balance!) {
      balance = balance! - amount;
    } else {
      print("falied");
    }
  }

  void displayBalance() {
    print("Balance: $balance");
  }
}

void main() {
  BankAccount account = BankAccount();

  account.accountNumber = "12345";
  account.ownerName = "Ahmed";
  account.balance = 1000;

  account.deposit(500);
  account.displayBalance();

  account.withdraw(200);
  account.displayBalance();
}