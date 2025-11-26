abstract class Either<L, R> {
	T fold<T>(T Function(L l) leftFn, T Function(R r) rightFn);

	// --- 공통 getter 선언 ---
	bool get isLeft;
	bool get isRight;

	L get left;
	R get right;
}

// ==============================
// Left
// ==============================
class Left<L, R> extends Either<L, R> {
	final L value;
	Left(this.value);

	@override
	T fold<T>(T Function(L l) leftFn, T Function(R r) rightFn) => leftFn(value);

	@override
	bool get isLeft => true;

	@override
	bool get isRight => false;

	@override
	L get left => value;

	@override
	R get right => throw StateError('Cannot get Right value from Left');
}

// ==============================
// Right
// ==============================
class Right<L, R> extends Either<L, R> {
	final R value;
	Right(this.value);

	@override
	T fold<T>(T Function(L l) leftFn, T Function(R r) rightFn) => rightFn(value);

	@override
	bool get isLeft => false;

	@override
	bool get isRight => true;

	@override
	L get left => throw StateError('Cannot get Left value from Right');

	@override
	R get right => value;
}
