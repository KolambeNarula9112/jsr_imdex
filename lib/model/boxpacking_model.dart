import 'package:jsr/model/scanner_model.dart';

class BoxPackingModel {
  String? status;
  String? message;
  List<BoxPackings>? boxPackings;

  BoxPackingModel({this.status, this.message, this.boxPackings});

  BoxPackingModel.fromJson({required Map<String, dynamic> json}) {
    print("BoxPackingModel.fromJson called with JSON: $json");
    status = json['status'];
    message = json['message'];
    print("Parsed status: $status, message: $message");
    if (json['boxPackings'] != null) {
      boxPackings = <BoxPackings>[];
      json['boxPackings'].forEach((v) {
        print("BoxPackings.fromJson called with: $v");
        BoxPackings boxPacking = BoxPackings.fromJson(v);
        boxPackings!.add(boxPacking);
        print("Box Packing Data: $boxPacking");
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (boxPackings != null) {
      data['boxPackings'] = boxPackings!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BoxPackings {
  String? sId;
  String? buyerPoid;
  String? boxname;
  List<Items>? items;
  String? ponumber;
  String? createdAt;
  String? updatedAt;
  int? iV;

  BoxPackings(
      {this.sId,
      this.buyerPoid,
      this.boxname,
      this.items,
      this.ponumber,
      this.createdAt,
      this.updatedAt,
      this.iV});

  BoxPackings.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    buyerPoid = json['buyerPoid'];
    boxname = json['boxname'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    ponumber = json['ponumber'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['buyerPoid'] = this.buyerPoid;
    data['boxname'] = this.boxname;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['ponumber'] = this.ponumber;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}