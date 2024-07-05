class VendorModel {
  bool? success;
  List<Data>? data;
  String? message;

  VendorModel({this.success, this.data, this.message});

  VendorModel.fromJson({required Map<String, dynamic> json}) {
    print('VendorModel.fromJson: JSON received: $json');
    
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
    
    // print('VendorModel.fromJson: Parsed success: $success');
    // print('VendorModel.fromJson: Parsed data: $data');
    // print('VendorModel.fromJson: Parsed message: $message');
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
    print('Data.fromJson: JSON received: $json');
    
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
    
    // print('Data.fromJson: Parsed sId: $sId');
    // print('Data.fromJson: Parsed name: $name');
    // print('Data.fromJson: Parsed companyName: $companyName');
    // print('Data.fromJson: Parsed gstno: $gstno');
    // print('Data.fromJson: Parsed phoneno: $phoneno');
    // print('Data.fromJson: Parsed vendorTypeId: $vendorTypeId');
    // print('Data.fromJson: Parsed documents: $documents');
    // print('Data.fromJson: Parsed accountNumber: $accountNumber');
    // print('Data.fromJson: Parsed bankName: $bankName');
    // print('Data.fromJson: Parsed accountHolderName: $accountHolderName');
    // print('Data.fromJson: Parsed ifscCode: $ifscCode');
    // print('Data.fromJson: Parsed street: $street');
    // print('Data.fromJson: Parsed country: $country');
    // print('Data.fromJson: Parsed state: $state');
    // print('Data.fromJson: Parsed city: $city');
    // print('Data.fromJson: Parsed pincode: $pincode');
    // print('Data.fromJson: Parsed addedAt: $addedAt');
    // print('Data.fromJson: Parsed iV: $iV');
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
    
    // print('Data.toJson: Generated JSON data: $data');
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
    print('VendorTypeId: Initialized with sId: $sId, name: $name, status: $status');
  }

  VendorTypeId.fromJson(Map<String, dynamic> json) {
    print('VendorTypeId.fromJson: JSON received: $json');
    
    sId = json['_id'];
    name = json['name'];
    status = json['status'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    iV = json['__v'];
    
    // print('VendorTypeId.fromJson: Parsed sId: $sId');
    // print('VendorTypeId.fromJson: Parsed name: $name');
    // print('VendorTypeId.fromJson: Parsed status: $status');
    // print('VendorTypeId.fromJson: Parsed createdAt: $createdAt');
    // print('VendorTypeId.fromJson: Parsed createdBy: $createdBy');
    // print('VendorTypeId.fromJson: Parsed iV: $iV');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['_id'] = sId;
    data['name'] = name;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = iV;
    
    // print('VendorTypeId.toJson: Generated JSON data: $data');
    
    return data;
  }
}



// class Data {
//   String? sId;
//   String? name;
//   String? companyName;
//   String? gstno;
//   int? phoneno;
//   List<VendorTypeId>? vendorTypeId;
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

//   Data(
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

//   Data.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     companyName = json['companyName'];
//     gstno = json['gstno'];
//     phoneno = json['phoneno'];
    // if (json['vendorTypeId'] != null) {
    //   vendorTypeId = <VendorTypeId>[];
    //   json['vendorTypeId'].forEach((v) {
    //     vendorTypeId!.add(new VendorTypeId.fromJson(v));
    //   });
    // }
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
//     if (this.vendorTypeId != null) {
//       data['vendorTypeId'] = this.vendorTypeId!.map((v) => v.toJson()).toList();
//     }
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

// class VendorTypeId {
//   String? sId;
//   String? name;
//   String? status;
//   String? createdAt;
//   String? createdBy;
//   int? iV;

//   VendorTypeId(
//       {this.sId,
//       this.name,
//       this.status,
//       this.createdAt,
//       this.createdBy,
//       this.iV});

//   VendorTypeId.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     status = json['status'];
//     createdAt = json['createdAt'];
//     createdBy = json['createdBy'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['_id'] = this.sId;
//     data['name'] = this.name;
//     data['status'] = this.status;
//     data['createdAt'] = this.createdAt;
//     data['createdBy'] = this.createdBy;
//     data['__v'] = this.iV;
//     return data;
//   }
// }