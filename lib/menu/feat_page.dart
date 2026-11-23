import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_project/controllers/premier_league_controllers.dart';

class FeatPage extends StatelessWidget {
  const FeatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final PremierLeagueControllers controller = Get.put(PremierLeagueControllers());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Tim Premier League"),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.teamList.isEmpty) {
          return const Center(child: Text("Data tim kosong"));
        }

        return ListView.builder(
          itemCount: controller.teamList.length,
          itemBuilder: (context, index) {
            final team = controller.teamList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: team.strBadge != null
                    ? Image.network(
                  team.strBadge!,
                  width: 45,
                  height: 45,
                  errorBuilder: (_, __, ___) => const Icon(Icons.shield),
                )
                    : const Icon(Icons.shield),
                title: Text(
                  team.strTeam ?? "-",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "${team.strTeam ?? '-'} • ${team.strStadium ?? '-'}",
                ),
              ),
            );
          },
        );
      }),
    );
  }
}