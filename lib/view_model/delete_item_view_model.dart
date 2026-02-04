import 'package:flutter/cupertino.dart';
import 'package:medigaze_app/response_model/delete_response.dart';
import '../utils/api_service.dart';

class DeleteItemViewModel extends ChangeNotifier {
  DeleteResponse? response;

  Future<bool> deleteItem(int id, String tableType, int adminId) async {
    response = await ApiService().deleteItem(
      id,
      tableType,
      adminId,
    );

    notifyListeners();
    return response?.success == true;
  }
}