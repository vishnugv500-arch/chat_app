library;
// ignore: depend_on_referenced_packages
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'dart:convert';

part 'create_public_movie_review.dart';

part 'get_public_movies.dart';

part 'get_user_watch_history.dart';

part 'update_list_description.dart';







class ExampleConnector {
  
  
  CreatePublicMovieReviewVariablesBuilder createPublicMovieReview ({required String movieId, required int rating, required String watchId, }) {
    return CreatePublicMovieReviewVariablesBuilder(dataConnect, movieId: movieId,rating: rating,watchId: watchId,);
  }
  
  
  GetPublicMoviesVariablesBuilder getPublicMovies () {
    return GetPublicMoviesVariablesBuilder(dataConnect, );
  }
  
  
  GetUserWatchHistoryVariablesBuilder getUserWatchHistory ({required String userId, }) {
    return GetUserWatchHistoryVariablesBuilder(dataConnect, userId: userId,);
  }
  
  
  UpdateListDescriptionVariablesBuilder updateListDescription ({required String id, required String description, }) {
    return UpdateListDescriptionVariablesBuilder(dataConnect, id: id,description: description,);
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-central1',
    'example',
    'jichat',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}

