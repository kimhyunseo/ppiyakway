# 삐약웨이 (Ppi-yak Way) - Claude AI Assistant Guide

## 프로젝트 개요

어린이 전용 보행 안전 네비게이션 앱. AI 행동 분석 및 실시간 교통 신호 데이터(공공데이터포털)를 활용해 횡단보도에서의 스몸비 현상을 감지하고 경고하는 Flutter 앱.

- **공모전**: 2026년 전국 통합데이터 활용 공모전 (행정안전부/한국지역정보개발원)
- **핵심 API**: 교통안전 신호등 실시간 정보(2종) - `apis.data.go.kr/B551982/rti`
- **타겟**: 초등학생(자녀 모드) + 학부모(부모 모드)

---

## 기술 스택

| 항목 | 선택 |
|------|------|
| Framework | Flutter (최신 stable) |
| 상태관리 | Riverpod (flutter_riverpod, riverpod_annotation) |
| 코드 생성 | riverpod_generator, freezed, json_serializable |
| 네트워크 | Dio + Retrofit |
| 로컬 저장 | SharedPreferences, Hive |
| 지도 | flutter_naver_map 또는 google_maps_flutter |
| 센서 | sensors_plus (IMU - 가속도/자이로) |
| 위치 | geolocator, flutter_background_geolocation |
| 푸시알림 | firebase_messaging (FCM) |
| 애니메이션 | lottie |
| DI | Riverpod Provider |
| 아키텍처 | Clean Architecture (3-layer) |

---

## 아키텍처 원칙

### Clean Architecture 3-Layer 구조

```
lib/
├── core/                          # 전역 공통 모듈
│   ├── constants/
│   │   ├── api_constants.dart     # API Base URL, 엔드포인트
│   │   └── app_constants.dart     # Geofencing 반경, 위험도 임계값 등
│   ├── error/
│   │   ├── exceptions.dart        # 커스텀 예외 클래스
│   │   └── failures.dart          # Failure sealed class
│   ├── network/
│   │   ├── dio_client.dart        # Dio 싱글턴 설정
│   │   └── api_interceptor.dart   # 인증키 자동 주입 인터셉터
│   ├── sensors/
│   │   └── sensor_service.dart    # IMU 센서 스트림 관리
│   └── utils/
│       ├── location_utils.dart    # 좌표 거리 계산 (Haversine)
│       └── direction_utils.dart   # GPS 방향 → 8방향 변환 (N/E/S/W/NE/SE/SW/NW)
│
├── features/
│   ├── auth/                      # 역할 선택 + 연동 코드
│   ├── guardian/                  # 자녀 모드
│   └── dashboard/                 # 부모 모드
│
└── main.dart
```

### Feature 내부 구조 (각 feature 동일하게 적용)

```
features/guardian/
├── data/
│   ├── datasources/
│   │   ├── signal_remote_datasource.dart     # API 호출
│   │   └── signal_remote_datasource_impl.dart
│   ├── models/
│   │   ├── crossroad_map_model.dart          # /crsrd_map_info 응답 모델
│   │   ├── crossroad_map_model.freezed.dart
│   │   ├── crossroad_map_model.g.dart
│   │   ├── signal_info_model.dart            # /tl_drct_info 응답 모델
│   │   ├── signal_info_model.freezed.dart
│   │   └── signal_info_model.g.dart
│   └── repositories/
│       └── signal_repository_impl.dart
│
├── domain/
│   ├── entities/
│   │   ├── crossroad.dart                    # 교차로 엔티티
│   │   └── signal_state.dart                 # 신호 상태 엔티티
│   ├── repositories/
│   │   └── signal_repository.dart            # 추상 인터페이스
│   └── usecases/
│       ├── get_nearby_crossroad_usecase.dart  # 근처 교차로 조회
│       ├── get_signal_info_usecase.dart       # 실시간 신호 조회
│       └── calculate_risk_usecase.dart        # 위험도 R 산출
│
└── presentation/
    ├── pages/
    │   ├── guardian_main_page.dart
    │   └── danger_alert_page.dart
    ├── widgets/
    │   ├── signal_overlay_widget.dart
    │   ├── chick_character_widget.dart
    │   └── timer_display_widget.dart
    └── providers/
        ├── signal_provider.dart               # @riverpod 어노테이션 사용
        ├── sensor_provider.dart
        └── risk_provider.dart
```

---

## 공공데이터 API 명세

### Base URL
```
https://apis.data.go.kr/B551982/rti
```

### 1. 교차로 맵 정보 `GET /crsrd_map_info`

**파라미터:**
| 파라미터 | 타입 | 설명 |
|---------|------|------|
| serviceKey | String | 공공데이터포털 인증키 (필수) |
| stdgCd | String | 지자체코드 (법정동코드, 예: 서울 `1100000000`) |
| pageNo | String | 페이지 번호 |
| numOfRows | String | 한 페이지 결과 수 |
| type | String | 응답 형식 (`json`) |

**응답 주요 필드:**
```dart
// CrossroadMapModel
stdgCd        // 지자체 코드
lclgvNm       // 지자체명
crsrdId       // 교차로 ID (tl_drct_info 조회 시 사용)
crsrdNm       // 교차로명
mapCtptIntLat // 교차로 위도
mapCtptIntLot // 교차로 경도
lmtSpd        // 제한속도
```

### 2. 신호 잔여시간 정보 `GET /tl_drct_info`

**파라미터:** `/crsrd_map_info`와 동일

**응답 주요 필드 (8방향 × 6신호 유형):**
```dart
// 방향 접두사: nt(북), et(동), st(남), wt(서), ne(북동), se(남동), sw(남서), nw(북서)
// 신호 유형: Pdsg(보행), Stsg(직진), Ltsg(좌회전), Bcsg(자전거), Bssg(버스), Utsg(유턴)

// 예시 - 북쪽 보행신호:
ntPdsgRmndCs   // 북쪽 보행신호 잔여시간 (초)
ntPdsgSttsNm   // 북쪽 보행신호 점등상태명 (적색/녹색)
```

**삐약웨이에서 사용하는 필드 (보행신호만 추출):**
```dart
// PdsgRmndCs (보행 잔여시간) - 핵심 데이터
ntPdsgRmndCs, etPdsgRmndCs, stPdsgRmndCs, wtPdsgRmndCs,
nePdsgRmndCs, sePdsgRmndCs, swPdsgRmndCs, nwPdsgRmndCs

// PdsgSttsNm (보행 점등상태)
ntPdsgSttsNm, etPdsgSttsNm, stPdsgSttsNm, wtPdsgSttsNm,
nePdsgSttsNm, sePdsgSttsNm, swPdsgSttsNm, nwPdsgSttsNm
```

### API 호출 흐름

```
1. GPS로 현재 좌표 획득
2. 법정동코드(stdgCd)로 /crsrd_map_info 호출
3. Haversine 공식으로 가장 가까운 교차로 탐색 (Geofencing 반경: 50m)
4. crsrdId로 /tl_drct_info 호출
5. 사용자 이동 방향(GPS heading) → 8방향 변환 → 해당 방향 보행신호 추출
6. 신호 잔여시간 + 센서 데이터 → 위험도 R 계산
```

---

## 위험도 알고리즘

```dart
// R = w1 * Distraction(θ) + w2 * Speed(v) - w3 * Time(t_rem)
// 기본 가중치: w1=0.5, w2=0.3, w3=0.2

class RiskCalculator {
  static const double w1 = 0.5; // 스마트폰 기울기 가중치
  static const double w2 = 0.3; // 이동 속도 가중치
  static const double w3 = 0.2; // 잔여시간 가중치
  static const double threshold = 0.6; // 경고 임계값

  // θ: 기울기 각도 (0~90°) → 정규화 (0.0~1.0)
  // v: 이동 속도 (m/s) → 보행 여부 판단 (0.5~2.0 m/s = 보행)
  // t_rem: 신호 잔여시간 (초) → 정규화 (0~60초 기준)

  static double calculate({
    required double tiltAngle,      // IMU 자이로 센서
    required double walkingSpeed,   // GPS 속도
    required int remainingSeconds,  // 공공데이터 API
  }) {
    final distraction = (tiltAngle / 90.0).clamp(0.0, 1.0);
    final speed = (walkingSpeed > 0.5 && walkingSpeed < 2.0) ? 1.0 : 0.0;
    final timeRisk = remainingSeconds > 0
        ? (1.0 - remainingSeconds / 60.0).clamp(0.0, 1.0)
        : 1.0;

    return w1 * distraction + w2 * speed - w3 * timeRisk;
  }

  static bool isWarningRequired(double r) => r >= threshold;
}
```

---

## Riverpod 사용 규칙

### 어노테이션 기반 Provider 작성 (riverpod_generator 사용)

```dart
// ✅ 올바른 방식
@riverpod
Future<List<Crossroad>> nearbyCrossroads(
  NearbyCrossroadsRef ref,
  String stdgCd,
) async {
  final repository = ref.watch(signalRepositoryProvider);
  return repository.getNearbyCrossroads(stdgCd);
}

// ✅ Stream Provider (실시간 센서)
@riverpod
Stream<SensorData> sensorStream(SensorStreamRef ref) {
  return ref.watch(sensorServiceProvider).dataStream;
}

// ✅ StateNotifier는 @riverpod class로
@riverpod
class RiskNotifier extends _$RiskNotifier {
  @override
  double build() => 0.0;

  void update({required double tilt, required double speed, required int remaining}) {
    state = RiskCalculator.calculate(
      tiltAngle: tilt,
      walkingSpeed: speed,
      remainingSeconds: remaining,
    );
  }
}
```

### Provider 의존성 주입 규칙

```dart
// Repository는 항상 Provider로 노출
@riverpod
SignalRepository signalRepository(SignalRepositoryRef ref) {
  final remote = ref.watch(signalRemoteDatasourceProvider);
  return SignalRepositoryImpl(remote);
}

// Datasource
@riverpod
SignalRemoteDatasource signalRemoteDatasource(SignalRemoteDatasourceRef ref) {
  final dio = ref.watch(dioClientProvider);
  return SignalRemoteDatasourceImpl(dio);
}
```

---

## 코딩 컨벤션

### 파일명
- 스네이크 케이스: `signal_info_model.dart`
- Provider 파일: `*_provider.dart`
- UseCase 파일: `*_usecase.dart`

### 클래스명
- 파스칼 케이스: `SignalInfoModel`, `GetSignalInfoUsecase`
- Freezed 모델은 반드시 `@freezed` 어노테이션 사용

### Freezed 모델 템플릿

```dart
@freezed
class SignalState with _$SignalState {
  const factory SignalState({
    required String crossroadId,
    required String direction,        // 방향 (nt/et/st/wt/ne/se/sw/nw)
    required int pedestrianRemaining, // 보행신호 잔여시간 (초)
    required String pedestrianStatus, // 보행신호 점등상태 (적색/녹색)
    required DateTime fetchedAt,
  }) = _SignalState;

  factory SignalState.fromJson(Map<String, dynamic> json) =>
      _$SignalStateFromJson(json);
}
```

### UseCase 템플릿

```dart
// 모든 UseCase는 call() 메서드 하나만 가짐
class GetSignalInfoUsecase {
  final SignalRepository _repository;
  GetSignalInfoUsecase(this._repository);

  Future<Either<Failure, SignalState>> call(String crossroadId) {
    return _repository.getSignalInfo(crossroadId);
  }
}
```

### Repository 인터페이스 원칙

```dart
// domain layer - 추상 인터페이스만 정의
abstract class SignalRepository {
  Future<Either<Failure, List<Crossroad>>> getNearbyCrossroads(String stdgCd);
  Future<Either<Failure, SignalState>> getSignalInfo(String crossroadId);
}
```

---

## 주요 비즈니스 로직

### Geofencing (횡단보도 접근 감지)

```dart
// Haversine 공식으로 거리 계산
// 50m 이내 진입 시 앱 자동 활성화
const double GEOFENCE_RADIUS_METERS = 50.0;
```

### 방향 매핑 (GPS heading → API 필드명)

```dart
String getDirectionPrefix(double heading) {
  // heading: 0~360도 (0=북, 90=동, 180=남, 270=서)
  if (heading >= 337.5 || heading < 22.5) return 'nt';
  if (heading >= 22.5 && heading < 67.5) return 'ne';
  if (heading >= 67.5 && heading < 112.5) return 'et';
  if (heading >= 112.5 && heading < 157.5) return 'se';
  if (heading >= 157.5 && heading < 202.5) return 'st';
  if (heading >= 202.5 && heading < 247.5) return 'sw';
  if (heading >= 247.5 && heading < 292.5) return 'wt';
  return 'nw';
}
// → 접두사 + 'PdsgRmndCs' / 'PdsgSttsNm' 조합으로 필드명 생성
```

### 신호 폴링 주기

```dart
// 실시간성 확보를 위해 1초 간격 폴링
// Timer.periodic(Duration(seconds: 1), ...) 사용
// 앱이 백그라운드 진입 시 FCM으로 전환
```

---

## 화면 구성

| 화면 | Route | 설명 |
|------|-------|------|
| 역할 선택 | `/` | 부모/자녀 모드 선택, 연동 코드 입력 |
| 자녀 메인 | `/guardian` | 신호등 오버레이, 삐약이 캐릭터, 잔여시간 타이머 |
| 위험 경고 | `/guardian/alert` | 전체화면 경고 (R >= threshold 시 자동 push) |
| 부모 대시보드 | `/dashboard` | 실시간 자녀 상태, 안전점수 차트 |
| 안전 지도 | `/dashboard/map` | 이동 경로, 위험 구간 마킹 |

---

## Firebase 구성

```
- Realtime Database: 자녀의 실시간 위치/신호 상태 동기화
- FCM: 부모에게 횡단보도 진입/완료 알림
- Analytics: 안전점수 집계 데이터 저장
```

---

## 환경변수 관리

```dart
// .env (git ignore 필수)
PUBLIC_DATA_API_KEY=your_api_key_here
FIREBASE_PROJECT_ID=ppiyak-way

// flutter_dotenv 패키지로 로드
// 절대 하드코딩 금지
```

---

## 코드 생성 명령어

```bash
# Freezed + Riverpod Generator 실행
dart run build_runner build --delete-conflicting-outputs

# watch 모드 (개발 중)
dart run build_runner watch --delete-conflicting-outputs
```

---

## 개발 우선순위 (D-9 기준)

1. **Day 1-2**: 프로젝트 세팅, Clean Architecture 폴더 구조, API 연동 (교차로 맵 + 신호 잔여시간)
2. **Day 3-4**: GPS + Geofencing + 방향 매핑 로직
3. **Day 5-6**: IMU 센서 연동 + 위험도 R 계산 엔진
4. **Day 7**: 자녀 모드 UI (신호 오버레이, 삐약이 캐릭터, 경고창)
5. **Day 8**: 부모 모드 UI (대시보드, 안전점수 차트, 지도)
6. **Day 9**: Firebase 연동, FCM 알림, APK 빌드 및 제출

---

## 중요 주의사항

- **지자체코드(stdgCd) 없이 API 호출 불가** → 앱 첫 실행 시 GPS로 법정동코드 자동 추론 필요
- **API 커버리지**: C-ITS 미설치 지역은 신호 데이터 없음 → `K03 NODATA_ERROR` 처리 필수, fallback UI 제공
- **센서 권한**: `ACTIVITY_RECOGNITION`, `ACCESS_FINE_LOCATION` 런타임 권한 요청
- **배터리 최적화**: Geofencing 미진입 시 센서/폴링 중단으로 배터리 절약
- **어린이 UI**: 최소 터치 영역 48dp 이상, 텍스트 최소 18sp 이상