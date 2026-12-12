import 'package:flutter/material.dart';
import 'package:sohbet/saglayicilar/kimlik_saglayici.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'package:sohbet/sabitler.dart';
import 'package:sohbet/modeller/adim_grafik_verisi.dart';
import 'package:sohbet/servisler/http_istemcisi.dart';

class WeeklyStepsChart extends StatefulWidget {
  const WeeklyStepsChart({
    super.key,
  });

  @override
  State<WeeklyStepsChart> createState() => _WeeklyStepsChartState();
}

class _WeeklyStepsChartState extends State<WeeklyStepsChart> {
  late List<ChartStepsData> _chartData;

  Future<void> getWeeklyChartData() async {
    String token = Provider.of<AuthProvider>(context).authUser!.token;

    _chartData = (await HttpRequester.get(
      URL_WEEKLY_STEPS,
      token,
    ) as List)
        .map((user) => ChartStepsData.fromJson(user))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return AlertDialog(
      title: const Text('Haftalık Gidişat'),
      content: FutureBuilder(
        future: getWeeklyChartData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if ((snapshot.hasError && snapshot.error is String)) {
            return Center(child: Text(snapshot.error as String));
          }

          final int totalStepsOfWeek = _chartData.fold(0, (int sum, ChartStepsData data) => sum + data.steps);
          final String totalkCal = (totalStepsOfWeek / 1000 * 3).toStringAsFixed(2);
          final String totalKm = (totalStepsOfWeek / 1000 * 0.6).toStringAsFixed(2);
          return SizedBox(
            width: size.width * 0.8,
            height: size.height * 0.6,
            child: Column(
              children: [
                Expanded(
                  child: SfCartesianChart(
                    series: <CartesianSeries>[
                      BarSeries<ChartStepsData, int>(
                        dataSource: _chartData,
                        xValueMapper: (ChartStepsData data, _) => data.day,
                        yValueMapper: (ChartStepsData data, _) => data.steps,
                        dataLabelSettings:
                            const DataLabelSettings(isVisible: true),
                      ),
                    ],
                    primaryXAxis: CategoryAxis(),
                    primaryYAxis: NumericAxis(
                      edgeLabelPlacement: EdgeLabelPlacement.shift,
                      title: AxisTitle(text: 'Adım'),
                    ),
                  ),
                ),
                Text("Toplam adım: $totalStepsOfWeek"),
                const SizedBox(height: 3),
                Text("Yakılan kalori: $totalkCal kcal"),
                const SizedBox(height: 3),
                Text("Mesafe: $totalKm km"),
              ],
            ),
          );
        },
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Kapat'),
        ),
      ],
    );
  }
}
