import 'package:get/get.dart';
import 'package:hirehub/models/job_model.dart';
import 'package:hirehub/services/job_service.dart';

class JobController extends GetxController{

  JobService service = JobService();

  RxList<JobModel> jobs = <JobModel>[].obs;
  RxList<JobModel> filteredjobs = <JobModel>[].obs;

  RxString error = ''.obs;
  RxBool bookmarks = false.obs;

  @override
  void onInit(){
    fetchJobs();
    super.onInit();
  }

  Future<void> fetchJobs() async {
    try{
      jobs.value = await service.fetchJobs();

      filteredjobs.value = jobs;
    } catch(e){
      error.value = e.toString();
    }
  }

  void searchJobs(String value){
    filteredjobs.value = jobs.where((job){

      return job.title
          .toLowerCase()
          .contains(value.toLowerCase()) ||

          job.companyName
              .toLowerCase()
              .contains(value.toLowerCase());

    }).toList();
  }

  RxSet<String> bookmarkedJobs = <String>{}.obs;

  void toggleBookmark(String url) {
    if (bookmarkedJobs.contains(url)) {
      bookmarkedJobs.remove(url);
    } else {
      bookmarkedJobs.add(url);
    }
  }
}