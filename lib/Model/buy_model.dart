class buymodel {
  String buyid;
  String tripid;
  String userid;
  String seat;

  buymodel(
      {required this.buyid,
      required this.seat,
      required this.tripid,
      required this.userid});
  factory buymodel.fromjson(String id, Map data) {
    return buymodel(
        buyid: id,
        seat: data['seat'],
        tripid: data['tripid'],
        userid: data['userid']);
  }
}
