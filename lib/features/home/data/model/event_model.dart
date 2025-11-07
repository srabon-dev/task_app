import 'dart:convert';

List<EventModel> eventModelFromJson(String str) => List<EventModel>.from(json.decode(str).map((x) => EventModel.fromJson(x)));

String eventModelToJson(List<EventModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class EventModel {
  final int? id;
  final String? eventName;
  final String? eventTime;
  final String? recurrenceType;
  final int? intervalValue;
  final DateTime? startDate;
  final int? dayOfWeek;
  final int? weekOfMonth;
  final String? eventType;
  final DateTime? eventStartDate;
  final String? slug;
  final String? eventLink;
  final DateTime? occurrenceDate;
  final String? location;
  final String? banner;
  final String? coverImg;
  final String? shortDesc;
  final String? registrationStatus;

  EventModel({
    this.id,
    this.eventName,
    this.eventTime,
    this.recurrenceType,
    this.intervalValue,
    this.startDate,
    this.dayOfWeek,
    this.weekOfMonth,
    this.eventType,
    this.eventStartDate,
    this.slug,
    this.eventLink,
    this.occurrenceDate,
    this.location,
    this.banner,
    this.coverImg,
    this.shortDesc,
    this.registrationStatus,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) => EventModel(
    id: json["id"],
    eventName: json["event_name"],
    eventTime: json["event_time"],
    recurrenceType: json["recurrence_type"],
    intervalValue: json["interval_value"],
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    dayOfWeek: json["day_of_week"],
    weekOfMonth: json["week_of_month"],
    eventType: json["event_type"],
    eventStartDate: json["event_start_date"] == null ? null : DateTime.parse(json["event_start_date"]),
    slug: json["slug"],
    eventLink: json["event_link"],
    occurrenceDate: json["occurrence_date"] == null ? null : DateTime.parse(json["occurrence_date"]),
    location: json["location"],
    banner: json["banner"],
    coverImg: json["cover_img"],
    shortDesc: json["short_desc"],
    registrationStatus: json["registration_status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "event_name": eventName,
    "event_time": eventTime,
    "recurrence_type": recurrenceType,
    "interval_value": intervalValue,
    "start_date": startDate?.toIso8601String(),
    "day_of_week": dayOfWeek,
    "week_of_month": weekOfMonth,
    "event_type": eventType,
    "event_start_date": eventStartDate?.toIso8601String(),
    "slug": slug,
    "event_link": eventLink,
    "occurrence_date": "${occurrenceDate!.year.toString().padLeft(4, '0')}-${occurrenceDate!.month.toString().padLeft(2, '0')}-${occurrenceDate!.day.toString().padLeft(2, '0')}",
    "location": location,
    "banner": banner,
    "cover_img": coverImg,
    "short_desc": shortDesc,
    "registration_status": registrationStatus,
  };
}
