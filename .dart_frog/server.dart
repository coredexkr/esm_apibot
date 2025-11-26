// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, implicit_dynamic_list_literal

import 'dart:io';

import 'package:dart_frog/dart_frog.dart';


import '../routes/rtm/zone/index.dart' as rtm_zone_index;
import '../routes/rtm/msp/index.dart' as rtm_msp_index;

import '../routes/_middleware.dart' as middleware;
import '../routes/rtm/_middleware.dart' as rtm_middleware;

void main() async {
  final address = InternetAddress.tryParse('') ?? InternetAddress.anyIPv6;
  final port = int.tryParse(Platform.environment['PORT'] ?? '8080') ?? 8080;
  hotReload(() => createServer(address, port));
}

Future<HttpServer> createServer(InternetAddress address, int port) {
  final handler = Cascade().add(buildRootHandler()).handler;
  return serve(handler, address, port);
}

Handler buildRootHandler() {
  final pipeline = const Pipeline().addMiddleware(middleware.middleware);
  final router = Router()
    ..mount('/rtm/msp', (context) => buildRtmMspHandler()(context))
    ..mount('/rtm/zone', (context) => buildRtmZoneHandler()(context));
  return pipeline.addHandler(router);
}

Handler buildRtmMspHandler() {
  final pipeline = const Pipeline().addMiddleware(rtm_middleware.middleware);
  final router = Router()
    ..all('/', (context) => rtm_msp_index.onRequest(context,));
  return pipeline.addHandler(router);
}

Handler buildRtmZoneHandler() {
  final pipeline = const Pipeline().addMiddleware(rtm_middleware.middleware);
  final router = Router()
    ..all('/', (context) => rtm_zone_index.onRequest(context,));
  return pipeline.addHandler(router);
}

