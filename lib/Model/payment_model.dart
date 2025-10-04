class paymentmodel {
  String paymentid;
  String cardnumber;
  String vailduntil;
  String cvv;
  String user;

  paymentmodel(
      {required this.user,
      required this.paymentid,
      required this.cardnumber,
      required this.cvv,
      required this.vailduntil});
}
