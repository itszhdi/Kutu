part of 'analyse_bloc.dart';

abstract class AnalyseEvent {}

class SaveBirthDateEvent extends AnalyseEvent {
  final DateTime birthDate;
  SaveBirthDateEvent(this.birthDate);
}

class SaveSexEvent extends AnalyseEvent {
  final String sex;
  SaveSexEvent(this.sex);
}

class SaveSkinTypeEvent extends AnalyseEvent {
  final List<String>? skinTypes;
  SaveSkinTypeEvent(this.skinTypes);
}

class GetSkinTypesEvent extends AnalyseEvent {
  final String lang;
  GetSkinTypesEvent({this.lang = 'ru'});
}

class SaveSkinDetailsEvent extends AnalyseEvent {
  final String? allergies;
  final String? comment;
  SaveSkinDetailsEvent({this.allergies, this.comment});
}

class GetAnalyseHistoryEvent extends AnalyseEvent {}

class SubmitSkinRatingEvent extends AnalyseEvent {
  final int rating;
  SubmitSkinRatingEvent(this.rating);
}
