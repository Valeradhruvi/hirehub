import 'dart:convert';

import 'package:hirehub/models/job_model.dart';
import 'package:http/http.dart' as http;

class JobService {
  Future<List<JobModel>> fetchJobs() async {
    try{
      final res = await http.get(Uri.parse('https://www.arbeitnow.com/api/job-board-api'));

      if(res.statusCode == 200){
        final jsonData = jsonDecode(res.body);

        List jobs = jsonData['data'];

        final list = jobs.map((e) => JobModel.fromJson(e)).toList();

        return list;
      }
      else{
        throw Exception('Jobs not found');
      }
    } catch(e){
      throw Exception('Failed');
    }
    
  }

}