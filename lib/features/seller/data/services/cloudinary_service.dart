import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../../../core/config/cloudinary_config.dart';

class CloudinaryService {

  Future<String> uploadImage(File image) async {

    Uri url = Uri.parse(

      "https://api.cloudinary.com/v1_1/${CloudinaryConfig.cloudName}/image/upload",

    );

    http.MultipartRequest request =
    http.MultipartRequest("POST", url);

    request.fields["upload_preset"] =
        CloudinaryConfig.uploadPreset;

    request.files.add(

      await http.MultipartFile.fromPath(

        "file",

        image.path,

      ),

    );

    http.StreamedResponse response =
    await request.send();

    if (response.statusCode == 200) {

      String result = await response.stream.bytesToString();

      Map<String, dynamic> data = jsonDecode(result);

      return data["secure_url"];

    } else {

      String error = await response.stream.bytesToString();

      throw Exception(error);

    }

  }

}