import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:sohbet/saglayicilar/konum_saglayici.dart';
import 'package:sohbet/servisler/izin_servisi.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:sohbet/parcalar/ust_cubuk.dart';
import 'package:sohbet/ekranlar/harita/bilesenler/harita_arkadas_listesi.dart';
import 'package:sohbet/ekranlar/harita/bilesenler/harita_bileseni.dart';
import 'package:sohbet/ekranlar/harita/bilesenler/konuma_don_butonu.dart';

class MapViewScreen extends StatefulWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  const MapViewScreen({required this.navigatorKey, super.key});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> with AutomaticKeepAliveClientMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late LocationProvider _locationProvider;
  final MapController _mapController = MapController();
  final PanelController _panelController = PanelController();

  @override
  void initState() {
    super.initState();
    _locationProvider = Provider.of<LocationProvider>(context, listen: false);
  }

  void onLocationError() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      key: _scaffoldKey,
      appBar: const TopBar(),
      body: FutureBuilder(
        future: _locationProvider.getCurrentPosition(onLocationError),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if ((snapshot.hasError && snapshot.error is String)) {
            return _buildNoPermissionPage(snapshot.error as String);
          } else {
            return SlidingUpPanel(
              backdropEnabled: true,
              color: Theme.of(context).cardColor,
              controller: _panelController,
              minHeight: size.height * 0.05,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(40.0)),
              body: Padding(
                padding:
                    const EdgeInsets.only(bottom: kBottomNavigationBarHeight),
                child: Stack(
                  children: [
                    MapWidget(mapController: _mapController),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Padding(
                        padding: EdgeInsets.only(
                            bottom:
                                size.height * 0.1 + kBottomNavigationBarHeight),
                        child: RepositionButton(mapController: _mapController),
                      ),
                    )
                  ],
                ),
              ),
              panel: MapFriendsList(
                mapController: _mapController,
                panelController: _panelController,
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildNoPermissionPage(String errorMessage) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Text(
            errorMessage,
            style: TextStyle(
              fontSize: Theme.of(context).textTheme.labelLarge?.fontSize,
            ),
          ),
          TextButton(
            onPressed: () async {
              await PermissionService.checkSinglePermission(
                Permission.location,
                _locationProvider.setPermission,
              );
              setState(() {});
            },
            child: const Text("Yenile"),
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
