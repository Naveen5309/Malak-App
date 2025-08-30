class PaginationRequest {
  final int page;
  final int perPage;
  final String? filter;

  PaginationRequest({
    required this.page,
    required this.perPage,
    this.filter,
  });
}
