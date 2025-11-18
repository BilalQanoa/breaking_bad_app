part of 'search_cubit.dart';

enum SearchStatus { idle, loading, success, failure }

const _kNoErrorChange = Object();

class SearchState extends Equatable {
  const SearchState({
    this.query = '',
    this.results = const [],
    this.status = SearchStatus.idle,
    this.errorMessage,
  });

  final String query;
  final List<Character> results;
  final SearchStatus status;
  final String? errorMessage;

  SearchState copyWith({
    String? query,
    List<Character>? results,
    SearchStatus? status,
    Object? errorMessage = _kNoErrorChange,
  }) {
    return SearchState(
      query: query ?? this.query,
      results: results ?? this.results,
      status: status ?? this.status,
      errorMessage: identical(errorMessage, _kNoErrorChange)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }

  bool get isSearching => status == SearchStatus.loading;
  bool get hasResults => results.isNotEmpty;
  bool get hasError => status == SearchStatus.failure && errorMessage != null;

  @override
  List<Object?> get props => [query, results, status, errorMessage];
}

