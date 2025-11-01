part of 'example.dart';

class GetUserWatchHistoryVariablesBuilder {
  String userId;

  final FirebaseDataConnect _dataConnect;
  GetUserWatchHistoryVariablesBuilder(this._dataConnect, {required  this.userId,});
  Deserializer<GetUserWatchHistoryData> dataDeserializer = (dynamic json)  => GetUserWatchHistoryData.fromJson(jsonDecode(json));
  Serializer<GetUserWatchHistoryVariables> varsSerializer = (GetUserWatchHistoryVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetUserWatchHistoryData, GetUserWatchHistoryVariables>> execute() {
    return ref().execute();
  }

  QueryRef<GetUserWatchHistoryData, GetUserWatchHistoryVariables> ref() {
    GetUserWatchHistoryVariables vars= GetUserWatchHistoryVariables(userId: userId,);
    return _dataConnect.query("GetUserWatchHistory", dataDeserializer, varsSerializer, vars);
  }
}

class GetUserWatchHistoryWatches {
  String id;
  String movieId;
  DateTime watchDate;
  String? location;
  GetUserWatchHistoryWatchesMovie movie;
  GetUserWatchHistoryWatches.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  movieId = nativeFromJson<String>(json['movieId']),
  watchDate = nativeFromJson<DateTime>(json['watchDate']),
  location = json['location'] == null ? null : nativeFromJson<String>(json['location']),
  movie = GetUserWatchHistoryWatchesMovie.fromJson(json['movie']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['movieId'] = nativeToJson<String>(movieId);
    json['watchDate'] = nativeToJson<DateTime>(watchDate);
    if (location != null) {
      json['location'] = nativeToJson<String?>(location);
    }
    json['movie'] = movie.toJson();
    return json;
  }

  GetUserWatchHistoryWatches({
    required this.id,
    required this.movieId,
    required this.watchDate,
    this.location,
    required this.movie,
  });
}

class GetUserWatchHistoryWatchesMovie {
  String title;
  int year;
  GetUserWatchHistoryWatchesMovie.fromJson(dynamic json):
  
  title = nativeFromJson<String>(json['title']),
  year = nativeFromJson<int>(json['year']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['title'] = nativeToJson<String>(title);
    json['year'] = nativeToJson<int>(year);
    return json;
  }

  GetUserWatchHistoryWatchesMovie({
    required this.title,
    required this.year,
  });
}

class GetUserWatchHistoryData {
  List<GetUserWatchHistoryWatches> watches;
  GetUserWatchHistoryData.fromJson(dynamic json):
  
  watches = (json['watches'] as List<dynamic>)
        .map((e) => GetUserWatchHistoryWatches.fromJson(e))
        .toList();

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['watches'] = watches.map((e) => e.toJson()).toList();
    return json;
  }

  GetUserWatchHistoryData({
    required this.watches,
  });
}

class GetUserWatchHistoryVariables {
  String userId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetUserWatchHistoryVariables.fromJson(Map<String, dynamic> json):
  
  userId = nativeFromJson<String>(json['userId']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userId'] = nativeToJson<String>(userId);
    return json;
  }

  GetUserWatchHistoryVariables({
    required this.userId,
  });
}

