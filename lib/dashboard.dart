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
      backgroundColor: const Color(0xFFF1F5F9),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0F172A),
        centerTitle: true,
        title: const Text(
          "Explore Jobs",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              width: double.infinity,

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Find Your Dream Job",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Explore thousands of opportunities worldwide",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: TextField(
                  onChanged: controller.searchJobs,

                  decoration: const InputDecoration(
                    hintText: "Search jobs or companies",

                    prefixIcon: Icon(Icons.search, color: Color(0xFF06B6D4)),

                    border: InputBorder.none,

                    contentPadding: EdgeInsets.symmetric(vertical: 16),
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
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),

                  const Spacer(),

                  Obx(
                    () => Text(
                      "${controller.filteredjobs.length} Jobs",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: Obx(() {
                if (controller.jobs.isEmpty && controller.error.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.error.isNotEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.wifi_off_rounded,
                          size: 80,
                          color: Colors.redAccent,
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
                    JobModel job = controller.filteredjobs[index];

                    return GestureDetector(
                      onTap: () {
                        Get.to(() => JobDetailScreen(job: job));
                      },

                      child: Container(
                        margin: const EdgeInsets.only(bottom: 18),

                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(24),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 28,

                                  backgroundColor: const Color(0xFFE0F7FA),

                                  child: const Icon(
                                    Icons.business_center_rounded,
                                    color: Color(0xFF06B6D4),
                                    size: 28,
                                  ),
                                ),

                                const SizedBox(width: 14),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        job.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,

                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF0F172A),
                                        ),
                                      ),

                                      const SizedBox(height: 4),

                                      Text(
                                        job.companyName,
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 14,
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
                                      controller.bookmarkedJobs.contains(
                                            job.url,
                                          )
                                          ? Icons.favorite
                                          : Icons.favorite_border,

                                      color:
                                          controller.bookmarkedJobs.contains(
                                            job.url,
                                          )
                                          ? Colors.redAccent
                                          : Colors.grey.shade400,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_rounded,
                                  size: 18,
                                  color: Color(0xFF06B6D4),
                                ),

                                const SizedBox(width: 6),

                                Expanded(
                                  child: Text(
                                    job.location,

                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),

                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE0F7FA),

                                    borderRadius: BorderRadius.circular(30),
                                  ),

                                  child: const Text(
                                    "Hiring",

                                    style: TextStyle(
                                      color: Color(0xFF0891B2),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                ElevatedButton.icon(
                                  onPressed: () {
                                    Get.to(() => JobDetailScreen(job: job));
                                  },

                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF06B6D4),

                                    foregroundColor: Colors.white,

                                    elevation: 0,

                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),

                                  icon: const Icon(Icons.arrow_forward),

                                  label: const Text("View"),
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
