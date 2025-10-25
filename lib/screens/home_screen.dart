import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/configs.dart';
import 'package:envoyer/constants/constants.dart';
import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/provider/darkmode.dart';
import 'package:envoyer/provider/filters.dart';
import 'package:envoyer/screens/add_complaint_screen.dart';
import 'package:envoyer/services/api/users/complaints.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/error_dialog.dart';
import 'package:envoyer/utils/position_getter.dart';
import 'package:envoyer/widgets/complaint_marker.dart';
import 'package:envoyer/widgets/expandable_fab.dart';
import 'package:envoyer/widgets/filter_dialog.dart';
import 'package:envoyer/widgets/search_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final MapController mapController = MapController();
  LatLng? positionMarker;
  List<ComplaintMarker> markers = [];
  bool isDarkMode = false;
  @override
  void initState() {
    final darkModeProvider =
        Provider.of<DarkModeProvider>(context, listen: false);
    darkModeProvider.isDarkModeEnabled().then((value) {
      setState(() {
        isDarkMode = value;
      });
    });
    ComplaintsApiService.getComplaints(context).then((value) {
      setState(() {
        markers = value
            .map((e) => ComplaintMarker(
                  complaint: e,
                ))
            .toList();
      });
    });
    final filterProvider = Provider.of<FilterProvider>(context, listen: false);
    filterProvider.addListener(() {
      ComplaintsApiService.getComplaints(context,
              statusFilters: filterProvider.statusFilters,
              priorityFilters: filterProvider.priorityFilters)
          .then((value) {
        setState(() {
          markers = value
              .map((e) => ComplaintMarker(
                    complaint: e,
                  ))
              .toList();
        });
      });
    });

    super.initState();
  }

  void moveToPosition(LatLng position, double zoom) {
    setState(() {
      mapController.move(position, zoom);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
                center: Constants.mapCenter,
                maxBounds: Constants.mapBounds,
                zoom: Constants.mapZoom,
                maxZoom: Constants.maxMapZoom,
                onTap: (tapPosition, point) {
                  setState(() {
                    positionMarker = point;
                  });
                },
                onLongPress: (tapPosition, point) {
                  setState(() {
                    positionMarker = point;
                  });
                }),
            children: [
              TileLayer(
                urlTemplate: Provider.of<DarkModeProvider>(context)
                                .isDarkMode !=
                            null &&
                        Provider.of<DarkModeProvider>(context).isDarkMode ==
                            true
                    ? 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png'
                    : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.envoyer',
                subdomains: const ['a', 'b', 'c'],
              ),
              MarkerLayer(
                markers: [
                  if (positionMarker != null)
                    Marker(
                      rotate: true,
                      point: positionMarker!,
                      width: 200,
                      height: 200,
                      builder: (context) =>
                          const Icon(Icons.add_location_alt, color: Colors.red),
                    ),
                  ...markers
                ],
              ),
            ],
          ),
          SafeArea(
              child: Align(
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                SearchTextField(moveToPosition: moveToPosition),
                Align(
                  alignment: Alignment.centerRight,
                  child: Column(
                    children: [
                      IconButton(
                          onPressed: () {
                            final controller = AnimationController(
                              duration: const Duration(milliseconds: 500),
                              vsync: this,
                            );

                            final animation =
                                Tween(begin: mapController.rotation, end: 0.0)
                                    .animate(CurvedAnimation(
                                        parent: controller,
                                        curve: Curves.easeIn));

                            animation.addListener(() {
                              mapController.rotate(animation.value);
                            });
                            controller.forward();
                          },
                          icon: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColor.white,
                                boxShadow: [
                                  BoxShadow(
                                      color: AppColor.black,
                                      offset: const Offset(0, 0.3),
                                      blurRadius: 3)
                                ]),
                            child: const Icon(
                              Icons.explore_outlined,
                              color: Colors.black,
                              size: 30,
                            ),
                          )),
                      // IconButton(
                      //     onPressed: () {
                      //       ComplaintsApiService.getComplaints(context,
                      //               isRefresh: true)
                      //           .then((value) {
                      //         setState(() {
                      //           markers = value
                      //               .map((e) => ComplaintMarker(
                      //                     complaint: e,
                      //                   ))
                      //               .toList();
                      //         });
                      //       });
                      //     },
                      //     icon: Container(
                      //       width: 50,
                      //       height: 50,
                      //       decoration: BoxDecoration(
                      //           shape: BoxShape.circle,
                      //           color: AppColor.white,
                      //           boxShadow: [
                      //             BoxShadow(
                      //                 color: AppColor.black,
                      //                 offset: const Offset(0, 0.3),
                      //                 blurRadius: 3)
                      //           ]),
                      //       child: const Icon(
                      //         Icons.refresh_outlined,
                      //         color: Colors.black,
                      //         size: 27,
                      //       ),
                      //     )),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
      floatingActionButtonLocation: ExpandableFab.location,
      floatingActionButton: Stack(alignment: Alignment.bottomRight, children: [
        Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ExpandableFab(
                distance: 50,
                type: ExpandableFabType.left,
                closeButtonStyle: ExpandableFabCloseButtonStyle(
                  child: Icon(Icons.close, color: AppColor.homeFabPrimaryText),
                  backgroundColor: AppColor.homeFabPrimary,
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(Config.fabRadius)),
                backgroundColor: AppColor.homeFabPrimary,
                child: Icon(Icons.add, color: AppColor.homeFabPrimaryText),
                children: [
                  FloatingActionButton.small(
                    backgroundColor: AppColor.homeFabSecondary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Config.fabRadius)),
                    heroTag: null,
                    child:
                        Icon(Icons.map, color: AppColor.homeFabSecondaryText),
                    onPressed: () {
                      if (positionMarker != null) {
                        Navigator.of(context).pushNamed(
                            Routes.addComplaintScreen,
                            arguments: AddComplaintArguments(positionMarker!));
                      } else {
                        showErrorDialog(
                            context, t(context).choosePositionError);
                      }
                    },
                  ),
                  FloatingActionButton.small(
                    backgroundColor: AppColor.homeFabSecondary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Config.fabRadius)),
                    heroTag: null,
                    child: Icon(Icons.my_location,
                        color: AppColor.homeFabSecondaryText),
                    onPressed: () async {
                      Position position = await determinePosition();
                      if (context.mounted) {
                        Navigator.of(context).pushNamed(
                            Routes.addComplaintScreen,
                            arguments: AddComplaintArguments(
                                LatLng(position.latitude, position.longitude)));
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ExpandableFab(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(Config.fabRadius)),
                backgroundColor: AppColor.homeFabSecondary,
                child: Icon(Icons.list, color: AppColor.homeFabSecondaryText),
                onTap: () {
                  Navigator.of(context).pushNamed(Routes.complaintsListScreen);
                },
              ),
              const SizedBox(height: 10),
              ExpandableFab(
                distance: 50,
                type: ExpandableFabType.left,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(Config.fabRadius)),
                backgroundColor: AppColor.homeFabSecondary,
                closeButtonStyle: ExpandableFabCloseButtonStyle(
                    backgroundColor: AppColor.homeFabSecondary,
                    foregroundColor: AppColor.homeFabSecondaryText),
                child: Icon(Icons.filter_list,
                    color: AppColor.homeFabSecondaryText),
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (_) {
                        return const FilterDialog();
                      });
                },
              )
            ]),
      ]),
    );
  }
}
