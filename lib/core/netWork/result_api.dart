sealed class ResultAPI<T> {}

class SuccessApi<T> extends ResultAPI<T> {
  SuccessApi(this.data);
  T? data;
}

class ErrorApi<T> extends ResultAPI<T> {
  ErrorApi(this.messageError);
  String messageError;

}