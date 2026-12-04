class CrossEventWrapper {
  final Object? _data;
  final String  _event;

  CrossEventWrapper(this._event, this._data);

  Object? data() {
    return _data;
  }

  String event() {
    return _event;
  }
}