

class AppUtils {
	static Future<Duration> delay () async => const Duration(milliseconds: 500);
	
	static int toInt(dynamic value) {
		if (value is int) return value;
		if (value is double) return value.floor();
		if (value is String) return int.tryParse(value) ?? 0;
		return 0;
	}
}