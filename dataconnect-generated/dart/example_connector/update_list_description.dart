part of 'example.dart';

class UpdateListDescriptionVariablesBuilder {
  String id;
  String description;

  final FirebaseDataConnect _dataConnect;
  UpdateListDescriptionVariablesBuilder(this._dataConnect, {required  this.id,required  this.description,});
  Deserializer<UpdateListDescriptionData> dataDeserializer = (dynamic json)  => UpdateListDescriptionData.fromJson(jsonDecode(json));
  Serializer<UpdateListDescriptionVariables> varsSerializer = (UpdateListDescriptionVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateListDescriptionData, UpdateListDescriptionVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateListDescriptionData, UpdateListDescriptionVariables> ref() {
    UpdateListDescriptionVariables vars= UpdateListDescriptionVariables(id: id,description: description,);
    return _dataConnect.mutation("UpdateListDescription", dataDeserializer, varsSerializer, vars);
  }
}

class UpdateListDescriptionListUpdate {
  String id;
  UpdateListDescriptionListUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  UpdateListDescriptionListUpdate({
    required this.id,
  });
}

class UpdateListDescriptionData {
  UpdateListDescriptionListUpdate? list_update;
  UpdateListDescriptionData.fromJson(dynamic json):
  
  list_update = json['list_update'] == null ? null : UpdateListDescriptionListUpdate.fromJson(json['list_update']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (list_update != null) {
      json['list_update'] = list_update!.toJson();
    }
    return json;
  }

  UpdateListDescriptionData({
    this.list_update,
  });
}

class UpdateListDescriptionVariables {
  String id;
  String description;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateListDescriptionVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  description = nativeFromJson<String>(json['description']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['description'] = nativeToJson<String>(description);
    return json;
  }

  UpdateListDescriptionVariables({
    required this.id,
    required this.description,
  });
}

