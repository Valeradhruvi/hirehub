import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/job_model.dart';
import 'controller/job_controller.dart';
import 'job_detail_screen.dart';

class JobDashboardScreen extends StatelessWidget {
  JobDashboardScreen({super.key});

  final JobController controller = Get.put(JobController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFF4F46E5),
        title: const Text(
          "Explore Jobs",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [

            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF4F46E5),
                    Color(0xFF6366F1),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Find Your Dream Job",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Explore thousands of opportunities",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black12,
                    ),
                  ],
                ),
                child: TextField(
                  onChanged: controller.searchJobs,
                  decoration: const InputDecoration(
                    hintText: "Search jobs or companies",
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    "Available Jobs",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Obx(
                        () => Text(
                      "${controller.filteredjobs.length} Jobs",
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: Obx(() {
                if (controller.jobs.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (controller.error.isNotEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        const Icon(
                          Icons.wifi_off,
                          size: 80,
                          color: Colors.red,
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          "Failed To Load Jobs",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        ElevatedButton(
                          onPressed: controller.fetchJobs,
                          child: const Text("Try Again"),
                        ),
                      ],
                    ),
                  );
                }

                if (controller.filteredjobs.isEmpty) {
                  return const Center(
                    child: Text(
                      "No Jobs Found",
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.filteredjobs.length,
                  itemBuilder: (context, index) {

                    JobModel job =
                    controller.filteredjobs[index];

                    return
                      GestureDetector(
                        onTap: () {
                          Get.to(
                                () => JobDetailScreen(
                              job: job,
                            ),
                          );
                        },
                        child: Container(
                          margin:
                          const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                            BorderRadius.circular(20),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              Row(
                                children: [

                                  CircleAvatar(
                                    radius: 25,
                                    backgroundColor:
                                    Colors.indigo.shade100,
                                    child: const Icon(
                                      Icons.business,
                                      color: Colors.indigo,
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [

                                        Text(
                                          job.title,
                                          maxLines: 2,
                                          overflow:
                                          TextOverflow.ellipsis,
                                          style:
                                          const TextStyle(
                                            fontSize: 16,
                                            fontWeight:
                                            FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 4),

                                        Text(
                                          job.companyName,
                                          style:
                                          const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  Obx(
                                        () => IconButton(
                                      onPressed: () {
                                        controller.toggleBookmark(job.url);
                                      },
                                      icon: Icon(
                                        controller.bookmarkedJobs.contains(job.url)
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 15),

                              Row(
                                children: [

                                  const Icon(
                                    Icons.location_on,
                                    size: 18,
                                    color: Colors.grey,
                                  ),

                                  const SizedBox(width: 5),

                                  Expanded(
                                    child: Text(
                                      job.location,
                                      style:
                                      const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 15),

                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                                children: [

                                  Container(
                                    padding:
                                    const EdgeInsets
                                        .symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration:
                                    BoxDecoration(
                                      color: Colors
                                          .green.shade50,
                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                          20),
                                    ),
                                    child: const Text(
                                      "Job Opening",
                                      style:
                                      TextStyle(
                                        color:
                                        Colors.green,
                                        fontWeight:
                                        FontWeight
                                            .w600,
                                      ),
                                    ),
                                  ),

                                  ElevatedButton.icon(
                                    onPressed: () {
                                      Get.to(
                                            () =>
                                            JobDetailScreen(
                                              job: job,
                                            ),
                                      );
                                    },
                                    icon: const Icon(
                                        Icons.arrow_forward),
                                    label:
                                    const Text("View"),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );

                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}