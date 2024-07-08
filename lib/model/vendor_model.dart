class VendorModel {
  bool? success;
  List<Data>? data;
  String? message;

  VendorModel({this.success, this.data, this.message});

  VendorModel.fromJson({required Map<String, dynamic> json}) {
    // print('VendorModel.fromJson: JSON received: $json');

    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;

    // print('VendorModel.toJson: Generated JSON data: $data');
    return data;
  }
}

class Data {
  String? sId;
  String? name;
  String? companyName;
  String? gstno;
  int? phoneno;
  List<VendorTypeId>? vendorTypeId;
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

  Data({
    this.sId,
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
    this.iV,
  });

  Data.fromJson(Map<String, dynamic> json) {
    // print('Data.fromJson: JSON received: $json');

    sId = json['_id'];
    name = json['name'];
    companyName = json['companyName'];
    gstno = json['gstno'];
    phoneno = json['phoneno'];
    if (json['vendorTypeId'] != null) {
      vendorTypeId = <VendorTypeId>[];
      json['vendorTypeId'].forEach((v) {
        vendorTypeId!.add(VendorTypeId.fromJson(v));
      });
    }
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['companyName'] = companyName;
    data['gstno'] = gstno;
    data['phoneno'] = phoneno;
    if (vendorTypeId != null) {
      data['vendorTypeId'] = vendorTypeId!.map((v) => v.toJson()).toList();
    }
    data['documents'] = documents;
    data['accountNumber'] = accountNumber;
    data['bankName'] = bankName;
    data['accountHolderName'] = accountHolderName;
    data['ifscCode'] = ifscCode;
    data['street'] = street;
    data['country'] = country;
    data['state'] = state;
    data['city'] = city;
    data['pincode'] = pincode;
    data['addedAt'] = addedAt;
    data['__v'] = iV;

    return data;
  }
}

class VendorTypeId {
  String? sId;
  String? name;
  String? status;
  String? createdAt;
  String? createdBy;
  int? iV;

  VendorTypeId({
    this.sId,
    this.name,
    this.status,
    this.createdAt,
    this.createdBy,
    this.iV,
  }) {
    print(
        'VendorTypeId: Initialized with sId: $sId, name: $name, status: $status');
  }

  VendorTypeId.fromJson(Map<String, dynamic> json) {
    // print('VendorTypeId.fromJson: JSON received: $json');

    sId = json['_id'];
    name = json['name'];
    status = json['status'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['_id'] = sId;
    data['name'] = name;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = iV;

    return data;
  }
}
