# dataconnect_generated SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
ExampleConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### GetPublicMovies
#### Required Arguments
```dart
// No required arguments
ExampleConnector.instance.getPublicMovies().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetPublicMoviesData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await ExampleConnector.instance.getPublicMovies();
GetPublicMoviesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = ExampleConnector.instance.getPublicMovies().ref();
ref.execute();

ref.subscribe(...);
```


### GetUserWatchHistory
#### Required Arguments
```dart
String userId = ...;
ExampleConnector.instance.getUserWatchHistory(
  userId: userId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetUserWatchHistoryData, GetUserWatchHistoryVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await ExampleConnector.instance.getUserWatchHistory(
  userId: userId,
);
GetUserWatchHistoryData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String userId = ...;

final ref = ExampleConnector.instance.getUserWatchHistory(
  userId: userId,
).ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### CreatePublicMovieReview
#### Required Arguments
```dart
String movieId = ...;
int rating = ...;
String watchId = ...;
ExampleConnector.instance.createPublicMovieReview(
  movieId: movieId,
  rating: rating,
  watchId: watchId,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreatePublicMovieReview, we created `CreatePublicMovieReviewBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreatePublicMovieReviewVariablesBuilder {
  ...
   CreatePublicMovieReviewVariablesBuilder reviewText(String? t) {
   _reviewText.value = t;
   return this;
  }

  ...
}
ExampleConnector.instance.createPublicMovieReview(
  movieId: movieId,
  rating: rating,
  watchId: watchId,
)
.reviewText(reviewText)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreatePublicMovieReviewData, CreatePublicMovieReviewVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.createPublicMovieReview(
  movieId: movieId,
  rating: rating,
  watchId: watchId,
);
CreatePublicMovieReviewData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String movieId = ...;
int rating = ...;
String watchId = ...;

final ref = ExampleConnector.instance.createPublicMovieReview(
  movieId: movieId,
  rating: rating,
  watchId: watchId,
).ref();
ref.execute();
```


### UpdateListDescription
#### Required Arguments
```dart
String id = ...;
String description = ...;
ExampleConnector.instance.updateListDescription(
  id: id,
  description: description,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<UpdateListDescriptionData, UpdateListDescriptionVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.updateListDescription(
  id: id,
  description: description,
);
UpdateListDescriptionData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String description = ...;

final ref = ExampleConnector.instance.updateListDescription(
  id: id,
  description: description,
).ref();
ref.execute();
```

