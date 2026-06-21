import 'dart:io';
import 'dart:convert';

void main() async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 8080);
  
  print('=== Dart HTTP Server ===');
  print('Server running on http://localhost:8080');
  print('Endpoints: /, /hello, /time, /data');
  
  await for (HttpRequest request in server) {
    handleRequest(request);
  }
}

void handleRequest(HttpRequest request) {
  switch (request.uri.path) {
    case '/':
      request.response
        ..statusCode = 200
        ..headers.contentType = ContentType.html
        ..write('<html><body><h1>Dart HTTP Server</h1><p>Welcome!</p></body></html>')
        ..close();
      break;
    case '/hello':
      request.response
        ..statusCode = 200
        ..write('Hello from Dart Server!')
        ..close();
      break;
    case '/time':
      request.response
        ..statusCode = 200
        ..headers.contentType = ContentType.json
        ..write(jsonEncode({'time': DateTime.now().toString()}))
        ..close();
      break;
    case '/data':
      request.response
        ..statusCode = 200
        ..headers.contentType = ContentType.json
        ..write(jsonEncode({'name': 'Test', 'value': 123}))
        ..close();
      break;
    default:
      request.response
        ..statusCode = 404
        ..write('Not Found')
        ..close();
  }
}
