part of 'example.dart';

class GetPublicMoviesVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetPublicMoviesVariablesBuilder(this._dataConnect, );
  Deserializer<GetPublicMoviesData> dataDeserializer = (dynamic json)  => GetPublicMoviesData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetPublicMoviesData, void>> execute() {
    return ref().execute();
  }

  QueryRef<GetPublicMoviesData, void> ref() {
    
    return _dataConnect.query("GetPublicMovies", dataDeserializer, emptySerializer, null);
  }
}

class GetPublicMoviesMovies {
  String id;
  String title;
  String? summary;
  int year;
  List<String>? genres;
  GetPublicMoviesMovies.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  summary = json['summary'] == null ? null : nativeFromJson<String>(json['summary']),
  year = nativeFromJson<int>(json['year']),
  genres = json['genres'] == null ? null : (json['genres'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList();

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['title'] = nativeToJson<String>(title);
    if (summary != null) {
      json['summary'] = nativeToJson<String?>(summary);
    }
    json['year'] = nativeToJson<int>(year);
    if (genres != null) {
      json['genres'] = genres?.map((e) => nativeToJson<String>(e)).toList();
    }
    return json;
  }

  GetPublicMoviesMovies({
    required this.id,
    required this.title,
    this.summary,
    required this.year,
    this.genres,
  });
}

class GetPublicMoviesData {
  List<GetPublicMoviesMovies> movies;
  GetPublicMoviesData.fromJson(dynamic json):
  
  movies = (json['movies'] as List<dynamic>)
        .map((e) => GetPublicMoviesMovies.fromJson(e))
        .toList();

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['movies'] = movies.map((e) => e.toJson()).toList();
    return json;
  }

  GetPublicMoviesData({
    required this.movies,
  });
}

