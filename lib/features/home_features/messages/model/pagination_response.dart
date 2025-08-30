class PaginationResponse<T> {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final List<T> data;


  PaginationResponse({
    required this.currentPage,
    required this.totalPages,
    required this.data,
    this.totalItems = 0,
  });

  bool get isCompleted => currentPage >= totalPages;

  PaginationResponse<T> copyWith({
    int? currentPage,
    int? totalPages,
    int? totalItems,
    List<T>? data,
  }) {
    return PaginationResponse<T>(
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
      data: data ?? this.data,
    );
  }
}
