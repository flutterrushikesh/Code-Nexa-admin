class EditLectureModel {
  String id;
  String videoLink;
  DateTime expiresAt;

  EditLectureModel({
    required this.id,
    required this.videoLink,
    required this.expiresAt,
  });

  factory EditLectureModel.fromMap(String id, Map<String, dynamic> map) {
    return EditLectureModel(
      id: id,
      videoLink: map['videoLink'],
      expiresAt: map['expiresAt'].toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {"videoLink": videoLink, "expiresAt": expiresAt};
  }
}
