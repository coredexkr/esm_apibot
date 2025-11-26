import 'package:esm_apibot/core/exception/exception.dart';
import 'package:esm_apibot/rtm/bot/bots/cube.dart';
import 'package:esm_apibot/rtm/bot/bot_abstract.dart';

class RtmBotFactory {
  AbstractBot create(String vendor) {
    switch (vendor) {
      case 'cube':	return CubeBot();
      // case 'octo':	return OctoBot(logger: logger, httpFactory: httpFactory);
      // case 'hd':		return HDBot(logger: logger, httpFactory: httpFactory);
      // case 'eco':		return EcoBot(logger: logger, httpFactory: httpFactory);
      // case 'novel':	return NovelBot(logger: logger, httpFactory: httpFactory);
      // case 'dass':	return DassBot(logger: logger, httpFactory: httpFactory);
      // case 'lasi':	return LasiBot(logger: logger, httpFactory: httpFactory);
      default:		throw ValidationException('[Factory] 지원하지 않는 MPS 모델입니다: $vendor');
    }
  }
}