
✅ middleware (전역 / 폴더별 _middleware.dart)
	로깅 		 (지금처럼 AppLogger)
	인증처리	(JWT, API 키 확인)
	공통에러	(try/catch → 500 변환)
	공통 DI	(RtmApiService, Config 등)


✅ 라우터 파일 = HTTP 어댑터
	메서드 검증 (GET/POST/PUT 등)
	body/json 파싱
	DTO 생성 + 간단 validator 호출
	유효하지 않으면 400 바로 리턴
	핵심 핸들러 호출 (mspHandler(...))
	핸들러 결과를 HTTP Response로 감싸기


✅ Core BusinessLogic (dto+service)
	여기서는 HTTP를 완전히 모름.
	그냥 DTO와 서비스만 받아서 “비즈니스 결과 or 실패”만 리턴:


# 1.전역에러 미들웨어
	- Exception => Auth, Valid
	- global error catch
# 2.공통 Response Type

# 3.Domain Model
# 4.Auth 미들웨어 + Principal

# 5.Dio/Service 공통 정책 (timeout, retry, trace-id)
	- 타임아웃
	- 재시도(retry)
	- circuit breaker 느낌의 간단한 보호 로직
	- 공통 헤더 (User-Agent, trace-id 등)