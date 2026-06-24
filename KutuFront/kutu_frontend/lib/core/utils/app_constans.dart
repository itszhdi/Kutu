const String api = 'http://localhost:8000/api/v1';

// 192.168.8.12
// 10.0.2.2

const String staticApi = 'http://localhost:8000';

// CD %LOCALAPPDATA%\Android\Sdk\platform-tools
// adb reverse tcp:8000 tcp:8000
// flutter pub run intl_utils:generate

/// Builds an absolute URL for a static asset, percent-encoding each path
/// segment exactly once so filenames with spaces / `&` / `,` / etc. are
/// valid URIs. Returns an empty string for null/empty input; passes
/// through absolute http(s) URLs after normalizing them.
///
/// Note: pass RAW segments to the `Uri` constructor — it percent-encodes
/// them itself. Pre-encoding produces `%2520` (double-encoded) and 404s.
String buildStaticUrl(String? path) {
  if (path == null || path.isEmpty) return '';

  if (path.startsWith('http://') || path.startsWith('https://')) {
    final p = Uri.tryParse(path);
    if (p == null) return path;
    return Uri(
      scheme: p.scheme,
      userInfo: p.userInfo,
      host: p.host,
      port: p.hasPort ? p.port : null,
      pathSegments: p.pathSegments, // decoded by Uri.parse, re-encoded by ctor
      query: p.hasQuery ? p.query : null,
      fragment: p.hasFragment ? p.fragment : null,
    ).toString();
  }

  final base = Uri.parse(staticApi);
  final rawSegments = path
      .split('/')
      .where((s) => s.isNotEmpty)
      .toList(); // raw, not encoded
  return Uri(
    scheme: base.scheme,
    userInfo: base.userInfo,
    host: base.host,
    port: base.hasPort ? base.port : null,
    pathSegments: rawSegments,
  ).toString();
}
