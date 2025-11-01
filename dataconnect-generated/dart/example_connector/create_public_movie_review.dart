part of 'example.dart';

class CreatePublicMovieReviewVariablesBuilder {
  String movieId;
  int rating;
  final Optional<String> _reviewText = Optional.optional(nativeFromJson, nativeToJson);
  String watchId;

  final FirebaseDataConnect _dataConnect;  CreatePublicMovieReviewVariablesBuilder reviewText(String? t) {
   _reviewText.value = t;
   return this;
  }

  CreatePublicMovieReviewVariablesBuilder(this._dataConnect, {required  this.movieId,required  this.rating,required  this.watchId,});
  Deserializer<CreatePublicMovieReviewData> dataDeserializer = (dynamic json)  => CreatePublicMovieReviewData.fromJson(jsonDecode(json));
  Serializer<CreatePublicMovieReviewVariables> varsSerializer = (CreatePublicMovieReviewVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreatePublicMovieReviewData, CreatePublicMovieReviewVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreatePublicMovieReviewData, CreatePublicMovieReviewVariables> ref() {
    CreatePublicMovieReviewVariables vars= CreatePublicMovieReviewVariables(movieId: movieId,rating: rating,reviewText: _reviewText,watchId: watchId,);
    return _dataConnect.mutation("CreatePublicMovieReview", dataDeserializer, varsSerializer, vars);
  }
}

class CreatePublicMovieReviewReviewInsert {
  String id;
  CreatePublicMovieReviewReviewInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreatePublicMovieReviewReviewInsert({
    required this.id,
  });
}

class CreatePublicMovieReviewData {
  CreatePublicMovieReviewReviewInsert review_insert;
  CreatePublicMovieReviewData.fromJson(dynamic json):
  
  review_insert = CreatePublicMovieReviewReviewInsert.fromJson(json['review_insert']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['review_insert'] = review_insert.toJson();
    return json;
  }

  CreatePublicMovieReviewData({
    required this.review_insert,
  });
}

class CreatePublicMovieReviewVariables {
  String movieId;
  int rating;
  late Optional<String>reviewText;
  String watchId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreatePublicMovieReviewVariables.fromJson(Map<String, dynamic> json):
  
  movieId = nativeFromJson<String>(json['movieId']),
  rating = nativeFromJson<int>(json['rating']),
  watchId = nativeFromJson<String>(json['watchId']) {
  
  
  
  
    reviewText = Optional.optional(nativeFromJson, nativeToJson);
    reviewText.value = json['reviewText'] == null ? null : nativeFromJson<String>(json['reviewText']);
  
  
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['movieId'] = nativeToJson<String>(movieId);
    json['rating'] = nativeToJson<int>(rating);
    if(reviewText.state == OptionalState.set) {
      json['reviewText'] = reviewText.toJson();
    }
    json['watchId'] = nativeToJson<String>(watchId);
    return json;
  }

  CreatePublicMovieReviewVariables({
    required this.movieId,
    required this.rating,
    required this.reviewText,
    required this.watchId,
  });
}

