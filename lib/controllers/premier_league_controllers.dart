import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_project/models/team_model.dart';

class PremierLeagueControllers extends GetxController {
  var isLoading = false.obs;
  var teamList = <Team>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeams();
  }

  Future<void> fetchTeams() async {
    try {
      isLoading.value = true;
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final result = premierLeagueModelFromJson(response.body);
        teamList.value = result.teams ?? [];
      } else {
        Get.snackbar("Gagal", "Error server: ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Gagal", "Cek koneksi internet: $e");
    } finally {
      isLoading.value = false;
    }
  }
}