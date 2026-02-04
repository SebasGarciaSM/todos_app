sealed class UiState {}

class Initial extends UiState {}

class Loading extends UiState {}

class Success extends UiState {
  final dynamic data;

  Success(this.data);
}

class Error extends UiState {
  final String message;

  Error(this.message);
}
