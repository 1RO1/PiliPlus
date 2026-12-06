import 'package:PiliPlus/models_new/search/search_rcmd/data.dart';
import 'package:PiliPlus/models_new/search/search_trending/list.dart';
import 'package:PiliPlus/utils/recommend_filter.dart';

class SearchTrendingData extends SearchRcmdData {
  late int topCount;

  SearchTrendingData.fromJson(
    Map<String, dynamic> json, {
    bool needsTop = false,
  }) {
    list = (json['list'] as List<dynamic>?)
        ?.map((e) => SearchTrendingItemModel.fromJson(e))
        .where(
          (e) =>
              !RecommendFilter.filterTitle(e.keyword) &&
              !RecommendFilter.filterTitle(e.showName),
        )
        .toList();
    if (needsTop) {
      final topList = (json['top_list'] as List<dynamic>?)
          ?.map((e) => SearchTrendingItemModel.fromJson(e))
          .where(
            (e) =>
                !RecommendFilter.filterTitle(e.keyword) &&
                !RecommendFilter.filterTitle(e.showName),
          )
          .toList();
      topCount = topList?.length ?? 0;
      if (topList != null && topList.isNotEmpty) {
        if (list != null) {
          list!.insertAll(0, topList);
        } else {
          list = topList;
        }
      }
    }
  }
}
