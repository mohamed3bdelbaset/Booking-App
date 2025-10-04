class notificationmodel {
  String id;
  String notificationid;
  String tripid;
  String image;
  String title;
  String userid;
  String date;
  notificationmodel(
      {required this.id,
      required this.image,
      required this.notificationid,
      required this.tripid,
      required this.title,
      required this.date,
      required this.userid});
  factory notificationmodel.fromjson(String id, Map data) {
    return notificationmodel(
        id: id,
        image: data['image'],
        notificationid: data['notificationid'],
        tripid: data['tripid'],
        title: data['title'],
        date: data['date'],
        userid: data['userid']);
  }
}
