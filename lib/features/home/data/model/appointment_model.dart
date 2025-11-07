import 'dart:convert';

List<AppointmentModel> appointmentModelFromJson(String str) => List<AppointmentModel>.from(json.decode(str).map((x) => AppointmentModel.fromJson(x)));

String appointmentModelToJson(List<AppointmentModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AppointmentModel {
  final num? id;
  final String? note;
  final num? eventId;
  final num? slotId;
  final String? zoomMeetingLink;
  final DateTime? bookedAt;
  final String? time;
  final String? status;
  final num? reminderSent;
  final num? schoolId;
  final num? studentId;
  final String? userZone;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final num? zoomMeetingId;

  AppointmentModel({
    this.id,
    this.note,
    this.eventId,
    this.slotId,
    this.zoomMeetingLink,
    this.bookedAt,
    this.time,
    this.status,
    this.reminderSent,
    this.schoolId,
    this.studentId,
    this.userZone,
    this.createdAt,
    this.updatedAt,
    this.zoomMeetingId,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) => AppointmentModel(
    id: json["id"],
    note: json["note"],
    eventId: json["event_id"],
    slotId: json["slot_id"],
    zoomMeetingLink: json["zoom_meeting_link"],
    bookedAt: json["booked_at"] == null ? null : DateTime.parse(json["booked_at"]),
    time: json["time"],
    status: json["status"],
    reminderSent: json["reminder_sent"],
    schoolId: json["school_id"],
    studentId: json["student_id"],
    userZone: json["user_zone"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    zoomMeetingId: json["zoom_meeting_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "note": note,
    "event_id": eventId,
    "slot_id": slotId,
    "zoom_meeting_link": zoomMeetingLink,
    "booked_at": "${bookedAt!.year.toString().padLeft(4, '0')}-${bookedAt!.month.toString().padLeft(2, '0')}-${bookedAt!.day.toString().padLeft(2, '0')}",
    "time": time,
    "status": status,
    "reminder_sent": reminderSent,
    "school_id": schoolId,
    "student_id": studentId,
    "user_zone": userZone,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "zoom_meeting_id": zoomMeetingId,
  };
}
