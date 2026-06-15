class BodyRes {
  final int code;
  final Map<String, dynamic>? data;
  final ErrorBody? error;

  const BodyRes({required this.code, this.data, this.error});

  factory BodyRes.fromMap(Map<String, dynamic> map) {
    return BodyRes(
      code: map['code'] as int,
      data: map['data'] as Map<String, dynamic>?,
      error: map['error'] is Map<String, dynamic>
          ? ErrorBody.fromMap(map['error'] as Map<String, dynamic>)
          : null,
    );
  }

  bool get isSuccess => code >= 200 && code < 300;
}

class ErrorBody {
  final String type;
  final String message;
  final Map<String, List<String>>? fields;

  const ErrorBody({
    required this.type,
    required this.message,
    this.fields,
  });

  factory ErrorBody.fromMap(Map<String, dynamic> map) {
    final rawFields = map['fields'] as Map<String, dynamic>?;
    return ErrorBody(
      type: map['type'] as String,
      message: map['message'] as String,
      fields: rawFields?.map(
        (k, v) => MapEntry(k, List<String>.from(v as List)),
      ),
    );
  }
}
