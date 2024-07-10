class ScannerModel {
  String? status;
  String? message;
  BuyerPoData? buyerPoData;
  BuyerPoid? buyerPoid;

  ScannerModel({this.status, this.message, this.buyerPoData, this.buyerPoid});

  ScannerModel.fromJson({required Map<String, dynamic> json}) {
    status = json['status'];
    message = json['message'];
    buyerPoData = json['buyerPoData'] != null
        ? new BuyerPoData.fromJson(json['buyerPoData'])
        : null;
    buyerPoid = json['buyerPoid'] != null
        ? new BuyerPoid.fromJson(json['buyerPoid'])
        : null;
    print("ScannelModel:$json");
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.buyerPoData != null) {
      data['buyerPoData'] = this.buyerPoData!.toJson();
    }
    if (this.buyerPoid != null) {
      data['buyerPoid'] = this.buyerPoid!.toJson();
    }
    return data;
  }
}

class BuyerPoData {
  Styleno? styleno;
  Colorid? colorid;
  String? sizeno;
  String? currentstatus;
  String? sId;
  List<Items>? beadingreceivingcomments;
  List<Items>? stitchingreceivingcomments;
  List<Items>? finalrepaircomments;
  dynamic beaderid;
  Sticherid? sticherid;

  BuyerPoData(
      {this.styleno,
      this.colorid,
      this.sizeno,
      this.currentstatus,
      this.sId,
      this.beadingreceivingcomments,
      this.stitchingreceivingcomments,
      this.finalrepaircomments,
      this.beaderid,
      this.sticherid});

  BuyerPoData.fromJson(Map<String, dynamic> json) {
    styleno =
        json['styleno'] != null ? new Styleno.fromJson(json['styleno']) : null;
    colorid =
        json['colorid'] != null ? new Colorid.fromJson(json['colorid']) : null;
    sizeno = json['sizeno'];
    currentstatus = json['currentstatus'];
    sId = json['_id'];
    if (json['beadingreceivingcomments'] != null) {
      beadingreceivingcomments = <Items>[];
      json['beadingreceivingcomments'].forEach((v) {
        beadingreceivingcomments!.add(new Items.fromJson(v));
      });
    }
    if (json['stitchingreceivingcomments'] != null) {
      stitchingreceivingcomments = <Items>[];
      json['stitchingreceivingcomments'].forEach((v) {
        stitchingreceivingcomments!.add(new Items.fromJson(v));
      });
    }
    if (json['finalrepaircomments'] != null) {
      finalrepaircomments = <Items>[];
      json['finalrepaircomments'].forEach((v) {
        finalrepaircomments!.add(new Items.fromJson(v));
      });
    }
    if (json['beaderid'].runtimeType == String) {
      beaderid = json['beaderid'];
    } else {
      beaderid =
          json['beaderid'] != null ? Beaderid.fromJson(json['beaderid']) : null;
    }
    // beaderid = json['beaderid'] != null
    //     ? new Beaderid.fromJson(json['beaderid'])
    //     : null;
    sticherid = json['sticherid'] != null
        ? new Sticherid.fromJson(json['sticherid'])
        : null;

    print("BuyerPoData created from json:$json");
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.styleno != null) {
      data['styleno'] = this.styleno!.toJson();
    }
    if (this.colorid != null) {
      data['colorid'] = this.colorid!.toJson();
    }
    data['sizeno'] = this.sizeno;
    data['currentstatus'] = this.currentstatus;
    data['_id'] = this.sId;
    if (this.beadingreceivingcomments != null) {
      data['beadingreceivingcomments'] =
          this.beadingreceivingcomments!.map((v) => v.toJson()).toList();
    }
    if (this.stitchingreceivingcomments != null) {
      data['stitchingreceivingcomments'] =
          this.stitchingreceivingcomments!.map((v) => v.toJson()).toList();
    }
    if (this.finalrepaircomments != null) {
      data['finalrepaircomments'] =
          this.finalrepaircomments!.map((v) => v.toJson()).toList();
    }
    // if (this.beaderid != null) {
    //   data['beaderid'] = this.beaderid!.toJson();
    // }
    if(beaderid!=null){
      if(beaderid.runtimeType==String){
        data['beaderid']=beaderid;
      }else{
        data['beaderid']=beaderid!.toJson();
      }
    }
    if (this.sticherid != null) {
      data['sticherid'] = this.sticherid!.toJson();
    }
    return data;
  }
}

class Styleno {
  Cost? cost;
  String? sId;
  String? styleno;
  String? customerid;
  String? description;
  String? hscode;
  List<Items>? photos;
  List<Items>? items;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Styleno(
      {this.cost,
      this.sId,
      this.styleno,
      this.customerid,
      this.description,
      this.hscode,
      this.photos,
      this.items,
      this.createdAt,
      this.updatedAt,
      this.iV});

  Styleno.fromJson(Map<String, dynamic> json) {
    cost = json['cost'] != null ? new Cost.fromJson(json['cost']) : null;
    sId = json['_id'];
    styleno = json['styleno'];
    customerid = json['customerid'];
    description = json['description'];
    hscode = json['hscode'];
    if (json['photos'] != null) {
      photos = <Items>[];
      json['photos'].forEach((v) {
        photos!.add(new Items.fromJson(v));
      });
    }
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];

    print("Styleno created from json:$json");
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.cost != null) {
      data['cost'] = this.cost!.toJson();
    }
    data['_id'] = this.sId;
    data['styleno'] = this.styleno;
    data['customerid'] = this.customerid;
    data['description'] = this.description;
    data['hscode'] = this.hscode;
    if (this.photos != null) {
      data['photos'] = this.photos!.map((v) => v.toJson()).toList();
    }
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Cost {
  int? fabric;
  int? stitching;
  int? beading;
  int? living;
  int? check;
  int? finish;
  int? trim;
  int? overhead;
  int? km;
  int? grandtotal;
  String? currencyvalue;

  Cost(
      {this.fabric,
      this.stitching,
      this.beading,
      this.living,
      this.check,
      this.finish,
      this.trim,
      this.overhead,
      this.km,
      this.grandtotal,
      this.currencyvalue});

  Cost.fromJson(Map<String, dynamic> json) {
    fabric = json['fabric'];
    stitching = json['stitching'];
    beading = json['beading'];
    living = json['living'];
    check = json['check'];
    finish = json['finish'];
    trim = json['trim'];
    overhead = json['overhead'];
    km = json['km'];
    grandtotal = json['grandtotal'];
    currencyvalue = json['currencyvalue'];

    print("Cost created from json:$json");
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fabric'] = this.fabric;
    data['stitching'] = this.stitching;
    data['beading'] = this.beading;
    data['living'] = this.living;
    data['check'] = this.check;
    data['finish'] = this.finish;
    data['trim'] = this.trim;
    data['overhead'] = this.overhead;
    data['km'] = this.km;
    data['grandtotal'] = this.grandtotal;
    data['currencyvalue'] = this.currencyvalue;
    return data;
  }
}

class Items {
  String? rawmaterialcategoryId;
  String? rawmaterialtypeId;
  String? type;
  int? qty;
  String? remark;
  String? sId;

  Items(
      {this.rawmaterialcategoryId,
      this.rawmaterialtypeId,
      this.type,
      this.qty,
      this.remark,
      this.sId});

  Items.fromJson(Map<String, dynamic> json) {
    rawmaterialcategoryId = json['rawmaterialcategoryId'];
    rawmaterialtypeId = json['rawmaterialtypeId'];
    type = json['type'];
    qty = json['qty'];
    remark = json['remark'];
    sId = json['_id'];

    print("Items created from json:$json");
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rawmaterialcategoryId'] = this.rawmaterialcategoryId;
    data['rawmaterialtypeId'] = this.rawmaterialtypeId;
    data['type'] = this.type;
    data['qty'] = this.qty;
    data['remark'] = this.remark;
    data['_id'] = this.sId;
    return data;
  }
}

class Colorid {
  String? sId;
  String? name;
  String? abbreviation;
  String? status;
  String? createdAt;
  int? iV;

  Colorid(
      {this.sId,
      this.name,
      this.abbreviation,
      this.status,
      this.createdAt,
      this.iV});

  Colorid.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    abbreviation = json['abbreviation'];
    status = json['status'];
    createdAt = json['createdAt'];
    iV = json['__v'];

    print("Colorid created from json:$json");
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['abbreviation'] = this.abbreviation;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Beaderid {
  String? sId;
  String? name;
  String? companyName;
  String? gstno;
  int? phoneno;
  List<String>? vendorTypeId;
  List<String>? documents;
  int? accountNumber;
  String? bankName;
  String? accountHolderName;
  String? ifscCode;
  String? street;
  String? country;
  String? state;
  String? city;
  int? pincode;
  String? addedAt;
  int? iV;

  Beaderid(
      {this.sId,
      this.name,
      this.companyName,
      this.gstno,
      this.phoneno,
      this.vendorTypeId,
      this.documents,
      this.accountNumber,
      this.bankName,
      this.accountHolderName,
      this.ifscCode,
      this.street,
      this.country,
      this.state,
      this.city,
      this.pincode,
      this.addedAt,
      this.iV});

  Beaderid.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    companyName = json['companyName'];
    gstno = json['gstno'];
    phoneno = json['phoneno'];
    vendorTypeId = json['vendorTypeId'].cast<String>();
    documents = json['documents'].cast<String>();
    accountNumber = json['accountNumber'];
    bankName = json['bankName'];
    accountHolderName = json['accountHolderName'];
    ifscCode = json['ifscCode'];
    street = json['street'];
    country = json['country'];
    state = json['state'];
    city = json['city'];
    pincode = json['pincode'];
    addedAt = json['addedAt'];
    iV = json['__v'];
    print("Beaderid created from json:$json");
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['companyName'] = this.companyName;
    data['gstno'] = this.gstno;
    data['phoneno'] = this.phoneno;
    data['vendorTypeId'] = this.vendorTypeId;
    data['documents'] = this.documents;
    data['accountNumber'] = this.accountNumber;
    data['bankName'] = this.bankName;
    data['accountHolderName'] = this.accountHolderName;
    data['ifscCode'] = this.ifscCode;
    data['street'] = this.street;
    data['country'] = this.country;
    data['state'] = this.state;
    data['city'] = this.city;
    data['pincode'] = this.pincode;
    data['addedAt'] = this.addedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Sticherid {
  String? sId;
  String? name;
  String? companyName;
  String? gstno;
  int? phoneno;
  List<String>? vendorTypeId;
  List<String>? documents;
  int? accountNumber;
  String? bankName;
  String? accountHolderName;
  String? ifscCode;
  String? street;
  String? country;
  String? state;
  String? city;
  int? pincode;
  String? addedAt;
  int? iV;

  Sticherid(
      {this.sId,
      this.name,
      this.companyName,
      this.gstno,
      this.phoneno,
      this.vendorTypeId,
      this.documents,
      this.accountNumber,
      this.bankName,
      this.accountHolderName,
      this.ifscCode,
      this.street,
      this.country,
      this.state,
      this.city,
      this.pincode,
      this.addedAt,
      this.iV});

  Sticherid.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    companyName = json['companyName'];
    gstno = json['gstno'];
    phoneno = json['phoneno'];
    vendorTypeId = json['vendorTypeId'].cast<String>();
    documents = json['documents'].cast<String>();
    accountNumber = json['accountNumber'];
    bankName = json['bankName'];
    accountHolderName = json['accountHolderName'];
    ifscCode = json['ifscCode'];
    street = json['street'];
    country = json['country'];
    state = json['state'];
    city = json['city'];
    pincode = json['pincode'];
    addedAt = json['addedAt'];
    iV = json['__v'];

    print("Sticherid created from json:$json");
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['companyName'] = this.companyName;
    data['gstno'] = this.gstno;
    data['phoneno'] = this.phoneno;
    data['vendorTypeId'] = this.vendorTypeId;
    data['documents'] = this.documents;
    data['accountNumber'] = this.accountNumber;
    data['bankName'] = this.bankName;
    data['accountHolderName'] = this.accountHolderName;
    data['ifscCode'] = this.ifscCode;
    data['street'] = this.street;
    data['country'] = this.country;
    data['state'] = this.state;
    data['city'] = this.city;
    data['pincode'] = this.pincode;
    data['addedAt'] = this.addedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class BuyerPoid {
  String? sId;
  String? customerid;
  String? ponumber;
  String? jsrponumber;
  bool? isdelete;
  String? duedate;
  List<Items>? styles;
  String? createdAt;
  String? updatedAt;
  int? iV;

  BuyerPoid(
      {this.sId,
      this.customerid,
      this.ponumber,
      this.jsrponumber,
      this.isdelete,
      this.duedate,
      this.styles,
      this.createdAt,
      this.updatedAt,
      this.iV});

  BuyerPoid.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    customerid = json['customerid'];
    ponumber = json['ponumber'];
    jsrponumber = json['jsrponumber'];
    isdelete = json['isdelete'];
    duedate = json['duedate'];
    if (json['styles'] != null) {
      styles = <Items>[];
      json['styles'].forEach((v) {
        styles!.add(new Items.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    print('Items created from JSON: $json');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['customerid'] = this.customerid;
    data['ponumber'] = this.ponumber;
    data['jsrponumber'] = this.jsrponumber;
    data['isdelete'] = this.isdelete;
    data['duedate'] = this.duedate;
    if (this.styles != null) {
      data['styles'] = this.styles!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

// class ScannerModel {
//   String? status;
//   String? message;
//   BuyerPoData? buyerPoData;
//   BuyerPoid? buyerPoid;

//   ScannerModel({this.status, this.message, this.buyerPoData});

//   ScannerModel.fromJson({required Map<String, dynamic> json}) {
//     status = json['status'];
//     message = json['message'];
//     buyerPoData = json['buyerPoData'] != null
//         ? new BuyerPoData.fromJson(json['buyerPoData'])
//         : null;
//     buyerPoid = json['buyerPoid'] != null
//         ? new BuyerPoid.fromJson(json['buyerPoid'])
//         : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['status'] = this.status;
//     data['message'] = this.message;
//     if (this.buyerPoData != null) {
//       data['buyerPoData'] = this.buyerPoData!.toJson();
//     }
//     if (this.buyerPoid != null) {
//       data['buyerPoid'] = this.buyerPoid!.toJson();
//     }
//     return data;
//   }
// }

// class BuyerPoData {
//   Styleno? styleno;
//   Colorid? colorid;
//   String? sizeno;
//   String? currentstatus;
//   String? sId;
//   List<Items>? beadingreceivingcomments;
//   List<Items>? stitchingreceivingcomments;
//   List<Items>? finalrepaircomments;
//   String? beaderid;
//   Sticherid? sticherid;

//   BuyerPoData(
//       {this.styleno,
//       this.colorid,
//       this.sizeno,
//       this.currentstatus,
//       this.sId,
//       this.beadingreceivingcomments,
//       this.stitchingreceivingcomments,
//       this.finalrepaircomments,
//       this.beaderid,
//       this.sticherid});

//   BuyerPoData.fromJson(Map<String, dynamic> json) {
//     styleno =
//         json['styleno'] != null ? new Styleno.fromJson(json['styleno']) : null;
//     colorid =
//         json['colorid'] != null ? new Colorid.fromJson(json['colorid']) : null;
//     sizeno = json['sizeno'];
//     currentstatus = json['currentstatus'];
//     sId = json['_id'];
//     if (json['beadingreceivingcomments'] != null) {
//       beadingreceivingcomments = <Items>[];
//       json['beadingreceivingcomments'].forEach((v) {
//         beadingreceivingcomments!.add(Items.fromJson(v));
//       });
//     }
//     if (json['stitchingreceivingcomments'] != null) {
//       stitchingreceivingcomments = <Items>[];
//       json['stitchingreceivingcomments'].forEach((v) {
//         stitchingreceivingcomments!.add(new Items.fromJson(v));
//       });
//     }
//     if (json['finalrepaircomments'] != null) {
//       finalrepaircomments = <Items>[];
//       json['finalrepaircomments'].forEach((v) {
//         finalrepaircomments!.add(new Items.fromJson(v));
//       });
//     }
//     beaderid = json['beaderid'];
//     sticherid = json['sticherid'] != null
//         ? new Sticherid.fromJson(json['sticherid'])
//         : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.styleno != null) {
//       data['styleno'] = this.styleno!.toJson();
//     }
//     if (this.colorid != null) {
//       data['colorid'] = this.colorid!.toJson();
//     }
//     data['sizeno'] = this.sizeno;
//     data['currentstatus'] = this.currentstatus;
//     data['_id'] = this.sId;
//     if (this.beadingreceivingcomments != null) {
//       data['beadingreceivingcomments'] =
//           this.beadingreceivingcomments!.map((v) => v.toJson()).toList();
//     }
//     if (this.stitchingreceivingcomments != null) {
//       data['stitchingreceivingcomments'] =
//           this.stitchingreceivingcomments!.map((v) => v.toJson()).toList();
//     }
//     if (this.finalrepaircomments != null) {
//       data['finalrepaircomments'] =
//           this.finalrepaircomments!.map((v) => v.toJson()).toList();
//     }
//     data['beaderid'] = this.beaderid;
//     if (this.sticherid != null) {
//       data['sticherid'] = this.sticherid!.toJson();
//     }
//     return data;
//   }
// }

// class Styleno {
//   Cost? cost;
//   String? sId;
//   String? styleno;
//   String? customerid;
//   String? description;
//   String? hscode;
//   List<Items>? photos;
//   List<Items>? items;
//   String? createdAt;
//   String? updatedAt;
//   int? iV;

//   Styleno(
//       {this.cost,
//       this.sId,
//       this.styleno,
//       this.customerid,
//       this.description,
//       this.hscode,
//       this.photos,
//       this.items,
//       this.createdAt,
//       this.updatedAt,
//       this.iV});

//   Styleno.fromJson(Map<String, dynamic> json) {
//     cost = json['cost'] != null ? new Cost.fromJson(json['cost']) : null;
//     sId = json['_id'];
//     styleno = json['styleno'];
//     customerid = json['customerid'];
//     description = json['description'];
//     hscode = json['hscode'];
//     if (json['photos'] != null) {
//       photos = <Items>[];
//       json['photos'].forEach((v) {
//         photos!.add(new Items.fromJson(v));
//       });
//     }
//     if (json['items'] != null) {
//       items = <Items>[];
//       json['items'].forEach((v) {
//         items!.add(new Items.fromJson(v));
//       });
//     }
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.cost != null) {
//       data['cost'] = this.cost!.toJson();
//     }
//     data['_id'] = this.sId;
//     data['styleno'] = this.styleno;
//     data['customerid'] = this.customerid;
//     data['description'] = this.description;
//     data['hscode'] = this.hscode;
//     if (this.photos != null) {
//       data['photos'] = this.photos!.map((v) => v.toJson()).toList();
//     }
//     if (this.items != null) {
//       data['items'] = this.items!.map((v) => v.toJson()).toList();
//     }
//     data['createdAt'] = this.createdAt;
//     data['updatedAt'] = this.updatedAt;
//     data['__v'] = this.iV;
//     return data;
//   }
// }

// class Cost {
//   int? fabric;
//   int? stitching;
//   int? beading;
//   int? living;
//   int? check;
//   int? finish;
//   int? trim;
//   int? overhead;
//   int? km;
//   int? grandtotal;
//   String? currencyvalue;

//   Cost(
//       {this.fabric,
//       this.stitching,
//       this.beading,
//       this.living,
//       this.check,
//       this.finish,
//       this.trim,
//       this.overhead,
//       this.km,
//       this.grandtotal,
//       this.currencyvalue});

//   Cost.fromJson(Map<String, dynamic> json) {
//     fabric = json['fabric'];
//     stitching = json['stitching'];
//     beading = json['beading'];
//     living = json['living'];
//     check = json['check'];
//     finish = json['finish'];
//     trim = json['trim'];
//     overhead = json['overhead'];
//     km = json['km'];
//     grandtotal = json['grandtotal'];
//     currencyvalue = json['currencyvalue'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['fabric'] = this.fabric;
//     data['stitching'] = this.stitching;
//     data['beading'] = this.beading;
//     data['living'] = this.living;
//     data['check'] = this.check;
//     data['finish'] = this.finish;
//     data['trim'] = this.trim;
//     data['overhead'] = this.overhead;
//     data['km'] = this.km;
//     data['grandtotal'] = this.grandtotal;
//     data['currencyvalue'] = this.currencyvalue;
//     return data;
//   }
// }

// class Items {
//   String? rawmaterialcategoryId;
//   String? rawmaterialtypeId;
//   String? type;
//   int? qty;
//   String? remark;
//   String? sId;

//   Items(
//       {this.rawmaterialcategoryId,
//       this.rawmaterialtypeId,
//       this.type,
//       this.qty,
//       this.remark,
//       this.sId});

//   Items.fromJson(Map<String, dynamic> json) {
//     rawmaterialcategoryId = json['rawmaterialcategoryId'];
//     rawmaterialtypeId = json['rawmaterialtypeId'];
//     type = json['type'];
//     qty = json['qty'];
//     remark = json['remark'];
//     sId = json['_id'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['rawmaterialcategoryId'] = this.rawmaterialcategoryId;
//     data['rawmaterialtypeId'] = this.rawmaterialtypeId;
//     data['type'] = this.type;
//     data['qty'] = this.qty;
//     data['remark'] = this.remark;
//     data['_id'] = this.sId;
//     return data;
//   }
// }

// class Colorid {
//   String? sId;
//   String? name;
//   String? abbreviation;
//   String? status;
//   String? createdAt;
//   int? iV;

//   Colorid(
//       {this.sId,
//       this.name,
//       this.abbreviation,
//       this.status,
//       this.createdAt,
//       this.iV});

//   Colorid.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     abbreviation = json['abbreviation'];
//     status = json['status'];
//     createdAt = json['createdAt'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['_id'] = this.sId;
//     data['name'] = this.name;
//     data['abbreviation'] = this.abbreviation;
//     data['status'] = this.status;
//     data['createdAt'] = this.createdAt;
//     data['__v'] = this.iV;
//     return data;
//   }
// }

// class Sticherid {
//   String? sId;
//   String? name;
//   String? companyName;
//   String? gstno;
//   int? phoneno;
//   List<String>? vendorTypeId;
//   List<String>? documents;
//   int? accountNumber;
//   String? bankName;
//   String? accountHolderName;
//   String? ifscCode;
//   String? street;
//   String? country;
//   String? state;
//   String? city;
//   int? pincode;
//   String? addedAt;
//   int? iV;

//   Sticherid(
//       {this.sId,
//       this.name,
//       this.companyName,
//       this.gstno,
//       this.phoneno,
//       this.vendorTypeId,
//       this.documents,
//       this.accountNumber,
//       this.bankName,
//       this.accountHolderName,
//       this.ifscCode,
//       this.street,
//       this.country,
//       this.state,
//       this.city,
//       this.pincode,
//       this.addedAt,
//       this.iV});

//   Sticherid.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     companyName = json['companyName'];
//     gstno = json['gstno'];
//     phoneno = json['phoneno'];
//     vendorTypeId = json['vendorTypeId'].cast<String>();
//     documents = json['documents'].cast<String>();
//     accountNumber = json['accountNumber'];
//     bankName = json['bankName'];
//     accountHolderName = json['accountHolderName'];
//     ifscCode = json['ifscCode'];
//     street = json['street'];
//     country = json['country'];
//     state = json['state'];
//     city = json['city'];
//     pincode = json['pincode'];
//     addedAt = json['addedAt'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['_id'] = this.sId;
//     data['name'] = this.name;
//     data['companyName'] = this.companyName;
//     data['gstno'] = this.gstno;
//     data['phoneno'] = this.phoneno;
//     data['vendorTypeId'] = this.vendorTypeId;
//     data['documents'] = this.documents;
//     data['accountNumber'] = this.accountNumber;
//     data['bankName'] = this.bankName;
//     data['accountHolderName'] = this.accountHolderName;
//     data['ifscCode'] = this.ifscCode;
//     data['street'] = this.street;
//     data['country'] = this.country;
//     data['state'] = this.state;
//     data['city'] = this.city;
//     data['pincode'] = this.pincode;
//     data['addedAt'] = this.addedAt;
//     data['__v'] = this.iV;
//     return data;
//   }
// }
// class BuyerPoid {
//   String? sId;
//   String? customerid;
//   String? ponumber;
//   String? jsrponumber;
//   bool? isdelete;
//   String? duedate;
//   List<Items>? styles;
//   String? createdAt;
//   String? updatedAt;
//   int? iV;

//   BuyerPoid(
//       {this.sId,
//       this.customerid,
//       this.ponumber,
//       this.jsrponumber,
//       this.isdelete,
//       this.duedate,
//       this.styles,
//       this.createdAt,
//       this.updatedAt,
//       this.iV});

//   BuyerPoid.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     customerid = json['customerid'];
//     ponumber = json['ponumber'];
//     jsrponumber = json['jsrponumber'];
//     isdelete = json['isdelete'];
//     duedate = json['duedate'];
//     if (json['styles'] != null) {
//       styles = <Items>[];
//       json['styles'].forEach((v) {
//         styles!.add(new Items.fromJson(v));
//       });
//     }
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['_id'] = this.sId;
//     data['customerid'] = this.customerid;
//     data['ponumber'] = this.ponumber;
//     data['jsrponumber'] = this.jsrponumber;
//     data['isdelete'] = this.isdelete;
//     data['duedate'] = this.duedate;
//     if (this.styles != null) {
//       data['styles'] = this.styles!.map((v) => v.toJson()).toList();
//     }
//     data['createdAt'] = this.createdAt;
//     data['updatedAt'] = this.updatedAt;
//     data['__v'] = this.iV;
//     return data;
//   }
// }
