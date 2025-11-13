class UserModel {
  String? userid , name , email ,pic;
  UserModel({this.userid , this.name , this.email , this.pic});
  UserModel.fromJson(Map<String , dynamic> json){
    userid = json['userid'];
    name = json['name'];
    email = json['email'];
    pic = json['pic'];
  }
  toJson(){
    return {
      'userid' : userid,
      'name' : name,
      'email' : email,
      'pic' : pic,
    };
  }

}
