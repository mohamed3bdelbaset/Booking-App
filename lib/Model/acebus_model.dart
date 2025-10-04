class ticketsmodel {
  String User;
  String ticketid;
  String Distance;
  double Durationoftravel;
  String From;
  double Price;
  String Timeofarrival;
  String To;
  String Traveltime;
  String transportation;
  String day;
  bool oneway;
  ticketsmodel(
      {required this.User,
      required this.ticketid,
      required this.Distance,
      required this.Durationoftravel,
      required this.From,
      required this.Price,
      required this.Timeofarrival,
      required this.To,
      required this.Traveltime,
      required this.transportation,
      required this.day,
      required this.oneway});
  factory ticketsmodel.fromjson(String id, Map data) {
    return ticketsmodel(
        ticketid: id,
        User: data['User'],
        Distance: data['Distance'],
        Durationoftravel: data['Duration of travel'],
        From: data['From'],
        Price: data['Price'],
        Timeofarrival: data['Time of arrival'],
        To: data['To'],
        Traveltime: data['Travel time'],
        transportation: data['transportation '],
        day: data['day'],
        oneway: data['oneway']);
  }
}
