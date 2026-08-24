abstract class Payment {
  void pay();
}

class CashPayment extends Payment {
  @override
  void pay() {
    print("Payment by Cash");
  }
}

class CreditCardPayment extends Payment {
  @override
  void pay() {
    print("Payment by Credit Card");
  }
}

class PayPalPayment extends Payment {
  @override
  void pay() {
    print("Payment by PayPal");
  }
}

void main() {
  CashPayment cash = CashPayment();
  CreditCardPayment card = CreditCardPayment();
  PayPalPayment paypal = PayPalPayment();

  cash.pay();
  card.pay();
  paypal.pay();
}