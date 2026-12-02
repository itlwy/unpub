import 'package:angular/angular.dart';
import 'package:angular_router/angular_router.dart';
import 'package:unpub_web/app_service.dart';
import 'routes.dart';
import 'package:unpub_api/models.dart';

@Component(
  selector: 'home',
  templateUrl: 'home_component.html',
  directives: [routerDirectives, coreDirectives],
  exports: [RoutePaths],
  pipes: [DatePipe],
)
class HomeComponent implements OnActivate {
  final AppService appService;

  ListApi data;
  ListApi recentData;
  HomeComponent(this.appService);

  @override
  void onActivate(RouterState previous, RouterState current) async {
    appService.setLoading(true);
    final results = await Future.wait([
      appService.fetchPackages(size: 15),
      appService.fetchPackages(size: 6, sort: 'updatedAt'),
    ]);
    data = results[0];
    recentData = results[1];
    appService.setLoading(false);
  }

  getDetailUrl(ListApiPackage package) {
    return RoutePaths.detail.toUrl(parameters: {'name': package.name});
  }

  String getRecentlyUpdatedUrl() {
    return RoutePaths.list.toUrl(queryParameters: {'sort': 'updatedAt'});
  }
}
