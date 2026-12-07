import 'dart:js_interop';
import 'dart:js_interop_unsafe';

bool isGoogleMapsJsAvailable() {
  try {
    final google = globalContext.getProperty('google'.toJS);
    if (google == null || google.isUndefinedOrNull) return false;
    final maps = (google as JSObject).getProperty('maps'.toJS);
    return maps != null && !maps.isUndefinedOrNull;
  } catch (_) {
    return false;
  }
}
