import 'dart:math';

import '../../../core/utils/utils.dart';

class Paginate<T> {
  int totalPages;
  int currentPage;
  int totalCount;
  int recordsCount;
  int pageSize;
  Map<int, List<T>> data;

  // Add status counts
  int onlineCount;
  int offlineCount;
  int faultCount;
  int standbyCount;
  // New counts
  int distributorCount;
  int installerCount;
  int customerCount;
  int subAdminCount;
  // ✅ ACTIVE/INACTIVE COUNTS
  int activeCount;
  int inactiveCount;

  Paginate({
    this.totalPages = 0,
    this.currentPage = 1,
    this.totalCount = 0,
    this.pageSize = 10,
    Map<int, List<T>>? data,
    this.onlineCount = 0,
    this.offlineCount = 0,
    this.faultCount = 0,
    this.standbyCount = 0,
    this.distributorCount = 0,
    this.installerCount = 0,
    this.customerCount = 0,
    this.subAdminCount = 0,
    this.recordsCount = 0,
    // ✅ ACTIVE/INACTIVE DEFAULTS
    this.activeCount = 0,
    this.inactiveCount = 0,
  }) : data = data ?? {};

  factory Paginate.empty() => Paginate();

  Paginate<T> copyWith({
    int? totalPages,
    int? currentPage,
    int? totalCount,
    int? pageSize,
    Map<int, List<T>>? data,
    int? onlineCount,
    int? offlineCount,
    int? faultCount,
    int? standbyCount,
    int? distributorCount,
    int? installerCount,
    int? customerCount,
    int? subAdminCount,
    int? recordsCount,
    // ✅ ACTIVE/INACTIVE PARAMETERS
    int? activeCount,
    int? inactiveCount,
  }) {
    return Paginate<T>(
      totalPages: totalPages ?? this.totalPages,
      currentPage: currentPage ?? this.currentPage,
      totalCount: totalCount ?? this.totalCount,
      pageSize: pageSize ?? this.pageSize,
      data: data ?? this.data,
      onlineCount: onlineCount ?? this.onlineCount,
      offlineCount: offlineCount ?? this.offlineCount,
      faultCount: faultCount ?? this.faultCount,
      standbyCount: standbyCount ?? this.standbyCount,
      distributorCount: distributorCount ?? this.distributorCount,
      installerCount: installerCount ?? this.installerCount,
      customerCount: customerCount ?? this.customerCount,
      recordsCount: recordsCount ?? this.recordsCount,
      subAdminCount: subAdminCount ?? this.subAdminCount,
      activeCount: activeCount ?? this.activeCount,
      inactiveCount: inactiveCount ?? this.inactiveCount,
    );
  }

  factory Paginate.fromJson(
    String? dataKey,
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) dataFromJson,
  ) {
    final dataMap = json['data'] as Map<String, dynamic>? ?? json;
    final rawData = dataKey != null
        ? dataMap[dataKey]
        : dataMap.values.firstWhere((v) => v is List, orElse: () => []);
    final currentPage = dataMap["currentPage"] ?? 1;
    final List<T> pageItems = rawData is List
        ? parseList(rawData, dataFromJson).cast<T>()
        : const [];

    return Paginate<T>(
      data: {currentPage: pageItems},
      totalCount: dataMap["totalSize"] ?? dataMap["total"] ?? 0,
      totalPages: dataMap["totalPages"] ?? 0,
      currentPage: currentPage,
      pageSize: dataMap["pageSize"] ?? 10,
      onlineCount: dataMap["online"] ?? 0,
      offlineCount: dataMap["offline"] ?? 0,
      faultCount: dataMap["fault"] ?? 0,
      standbyCount: dataMap["standby"] ?? 0,
      distributorCount: dataMap["distributor"] ?? 0,
      installerCount: dataMap["installer"] ?? 0,
      customerCount: dataMap["customer"] ?? 0,
      subAdminCount: dataMap["subAdmin"] ?? 0,
      recordsCount: dataMap["recordsCount"] ?? 0,
      // ✅ PARSE ACTIVE/INACTIVE FROM API
      activeCount: dataMap["Active"] ?? dataMap["active"] ?? 0,
      inactiveCount: dataMap["InActive"] ?? dataMap["inactive"] ?? 0,
    );
  }

  factory Paginate.mergePagination({
    required Paginate<T> previousData,
    required Map<String, dynamic> newData,
    required T Function(Map<String, dynamic>) dataFromJson,
    String? dataKey,
  }) {
    final newPagination = Paginate<T>.fromJson(dataKey, newData, dataFromJson);
    List<T> allItems = [];
    for (var entry in previousData.data.entries) {
      allItems.addAll(entry.value);
    }
    allItems.addAll(newPagination.data[newPagination.currentPage] ?? []);
    Map<int, List<T>> mergedPageData = {};
    for (int pageNum = 1; pageNum <= newPagination.totalPages; pageNum++) {
      int startIndex = (pageNum - 1) * previousData.pageSize;
      int endIndex = pageNum * previousData.pageSize;
      if (startIndex < allItems.length) {
        mergedPageData[pageNum] = allItems.sublist(
          startIndex,
          min(endIndex, allItems.length),
        );
      } else {
        mergedPageData[pageNum] = [];
      }
    }

    return Paginate<T>(
      totalPages: newPagination.totalPages,
      currentPage: newPagination.currentPage,
      totalCount: newPagination.totalCount,
      pageSize: newPagination.pageSize,
      data: mergedPageData,
      onlineCount: newPagination.onlineCount,
      offlineCount: newPagination.offlineCount,
      faultCount: newPagination.faultCount,
      standbyCount: newPagination.standbyCount,
      distributorCount: newPagination.distributorCount,
      installerCount: newPagination.installerCount,
      customerCount: newPagination.customerCount,
      subAdminCount: newPagination.subAdminCount,
      activeCount: newPagination.activeCount,
      inactiveCount: newPagination.inactiveCount,
    );
  }

  factory Paginate.appendItem({
    required Paginate<T> data,
    required T item,
    int appendToPage = 1,
  }) {
    final currentPage = appendToPage;
    final existingPageData = (data.data[currentPage] ?? []).cast<T>();

    final List<T> updatedPageData = [item];
    updatedPageData.addAll(existingPageData);

    final updatedData = <int, List<T>>{};
    data.data.forEach((key, value) {
      updatedData[key] = value.cast<T>();
    });

    updatedData[currentPage] = updatedPageData;

    return data.copyWith(data: updatedData, totalCount: data.totalCount + 1);
  }

  factory Paginate.removeItem({required Paginate<T> data, required T item}) {
    final updatedData = Map<int, List<T>>.from(data.data);
    bool removed = false;
    updatedData.forEach((page, items) {
      final updatedItems = List<T>.from(items);
      if (updatedItems.remove(item)) {
        removed = true;
        updatedData[page] = updatedItems;
      }
    });
    if (!removed) {
      return data;
    }
    return data.copyWith(data: updatedData, totalCount: data.totalCount - 1);
  }

  List<T> getPageData(int pageNumber) {
    return data[pageNumber] ?? [];
  }

  bool hasPageCached(int pageNumber) {
    final pageData = getPageData(pageNumber);
    return pageData.isNotEmpty;
  }

  List<T> getCachedData() {
    return data.values.expand((pageData) => pageData).toList();
  }

  @override
  String toString() {
    return 'Paginate(totalPages: $totalPages, currentPage: $currentPage, '
        'total: $totalCount, cachedPages: ${data.keys.toList()}, '
        'online: $onlineCount, offline: $offlineCount, fault: $faultCount, standby: $standbyCount, '
        'subAdmin: $subAdminCount, distributor: $distributorCount, installer: $installerCount, customer: $customerCount, '
        'active: $activeCount, inactive: $inactiveCount)';
  }
}
