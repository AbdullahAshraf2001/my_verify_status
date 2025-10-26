class VerifyStatusResponse {
  VerifyStatusResponse({this.statusCode, this.message, this.data});

  VerifyStatusResponse.fromJson(dynamic json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(VerifyStatusData.fromJson(v));
      });
    }
  }

  String? statusCode;
  String? message;
  List<VerifyStatusData>? data;

  VerifyStatusResponse copyWith({
    String? statusCode,
    String? message,
    List<VerifyStatusData>? data,
  }) => VerifyStatusResponse(
    statusCode: statusCode ?? this.statusCode,
    message: message ?? this.message,
    data: data ?? this.data,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['statusCode'] = statusCode;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class VerifyStatusData {
  VerifyStatusData({
    this.itemCode,
    this.supplier,
    this.status,
    this.entryDate,
    this.packingDate,
    this.destructed,
    this.destructionReason,
    this.destructionDate,
    this.source,
    this.parent,
    this.directChildrenNumber,
    this.location,
    this.orderId,
    this.username,
    this.currentStatus,
    this.productDetails,
  });

  VerifyStatusData.fromJson(dynamic json) {
    itemCode = json['itemCode'];
    supplier = json['supplier'];
    status = json['status'];
    entryDate = json['entryDate'];
    packingDate = json['packingDate'];
    destructed = json['destructed'];
    destructionReason = json['destructionReason'];
    destructionDate = json['destructionDate'];
    source = json['source'];
    parent = json['parent'];
    directChildrenNumber = json['directChildrenNumber'];
    location = json['location'];
    orderId = json['orderId'];
    username = json['username'];
    currentStatus = json['currentStatus'];
    if (json['productDetails'] != null) {
      productDetails = [];
      json['productDetails'].forEach((v) {
        productDetails?.add(ProductDetails.fromJson(v));
      });
    }
  }

  String? itemCode;
  String? supplier;
  String? status;
  String? entryDate;
  String? packingDate;
  bool? destructed;
  dynamic destructionReason;
  dynamic destructionDate;
  String? source;
  String? parent;
  String? directChildrenNumber;
  String? location;
  String? orderId;
  String? username;
  String? currentStatus;
  List<ProductDetails>? productDetails;

  VerifyStatusData copyWith({
    String? itemCode,
    String? supplier,
    String? status,
    String? entryDate,
    String? packingDate,
    bool? destructed,
    dynamic destructionReason,
    dynamic destructionDate,
    String? source,
    String? parent,
    String? directChildrenNumber,
    String? location,
    String? orderId,
    String? username,
    String? currentStatus,
    List<ProductDetails>? productDetails,
  }) => VerifyStatusData(
    itemCode: itemCode ?? this.itemCode,
    supplier: supplier ?? this.supplier,
    status: status ?? this.status,
    entryDate: entryDate ?? this.entryDate,
    packingDate: packingDate ?? this.packingDate,
    destructed: destructed ?? this.destructed,
    destructionReason: destructionReason ?? this.destructionReason,
    destructionDate: destructionDate ?? this.destructionDate,
    source: source ?? this.source,
    parent: parent ?? this.parent,
    directChildrenNumber: directChildrenNumber ?? this.directChildrenNumber,
    location: location ?? this.location,
    orderId: orderId ?? this.orderId,
    username: username ?? this.username,
    currentStatus: currentStatus ?? this.currentStatus,
    productDetails: productDetails ?? this.productDetails,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['itemCode'] = itemCode;
    map['supplier'] = supplier;
    map['status'] = status;
    map['entryDate'] = entryDate;
    map['packingDate'] = packingDate;
    map['destructed'] = destructed;
    map['destructionReason'] = destructionReason;
    map['destructionDate'] = destructionDate;
    map['source'] = source;
    map['parent'] = parent;
    map['directChildrenNumber'] = directChildrenNumber;
    map['location'] = location;
    map['orderId'] = orderId;
    map['username'] = username;
    map['currentStatus'] = currentStatus;
    if (productDetails != null) {
      map['productDetails'] = productDetails?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class ProductDetails {
  ProductDetails({this.itemCode, this.name, this.type});

  ProductDetails.fromJson(dynamic json) {
    itemCode = json['itemCode'];
    name = json['name'];
    type = json['type'];
  }

  String? itemCode;
  String? name;
  String? type;

  ProductDetails copyWith({String? itemCode, String? name, String? type}) =>
      ProductDetails(
        itemCode: itemCode ?? this.itemCode,
        name: name ?? this.name,
        type: type ?? this.type,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['itemCode'] = itemCode;
    map['name'] = name;
    map['type'] = type;
    return map;
  }
}
