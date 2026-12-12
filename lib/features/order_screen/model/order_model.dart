class OrderModel {
  String? orderId;
  String? orderName;
  double? orderLat;
  double? orderLong;
  double? userLat;
  double? userLong;
  String? orderUserId;
  String? orderDate;
  String? orderStatus;


  OrderModel({
  this.orderId,
    this.orderName,
  this.orderLat,
  this.orderLong,
  this.userLat,
  this.userLong,
  this.orderUserId,
  this.orderDate,
   this.orderStatus,  

  

});
factory OrderModel.fromJson(Map<String,dynamic> json){
  return OrderModel(
orderId: json["order_id"] ??  "",
    orderName: json["order_Name"] ??  "",
    orderLat: json["order_Lat"] ,
    orderLong: json["order_Long"] ,
    userLat: json["user_Lat"] ,
    userLong: json["user_Long"],
    orderUserId: json["order_User_Id"]  ?? "",
    orderDate: json["order_Date"]  ?? "",
    orderStatus: json["order_Status"]  ?? "",
    );
}
Map<String,dynamic> toJson(){
  final Map<String,dynamic> data= <String,dynamic>{};
data["order_id"] = orderId;
  data["order_Name"] = orderName;
  data["order_Lat"] = orderLat;
  data["order_Long"] = orderLong;
  data["user_Lat"] = userLat;
  data["user_Long"] = userLong;
  data["order_User_Id"] = orderUserId;
  data["order_Date"] = orderDate;
  data["order_Status"] = orderStatus;
return data;
}
  
}

