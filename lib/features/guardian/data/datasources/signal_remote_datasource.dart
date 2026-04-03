import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/crossroad_map_model.dart';
import '../models/signal_info_model.dart';

part 'signal_remote_datasource.g.dart';

/// 공공데이터포털 실시간 시스템 Retrofit 클라이언트 인터페이스
@RestApi()
abstract class SignalRemoteDatasource {
  factory SignalRemoteDatasource(Dio dio, {String baseUrl}) = _SignalRemoteDatasource;

  /// 교차로 맵 정보 조회
  @GET(ApiConstants.crossroadMapInfo)
  Future<List<CrossroadMapModel>> getNearbyCrossroads({
    @Query('stdgCd') required String stdgCd,
    @Query('pageNo') String pageNo = '1',
    @Query('numOfRows') String numOfRows = '100',
    @Query('type') String type = 'json',
  });

  /// 교차로 신호 잔여시간 정보 조회
  @GET(ApiConstants.trafficLightDirectionInfo)
  Future<List<SignalInfoModel>> getSignalInfo({
    @Query('stdgCd') required String stdgCd,
    // Note: 실제 API 호출 시 해당 crsrdId가 포함되는지 stdgCd+필터로 찾는지 API 문서를 참조해야 하나 
    // 여기서는 기획서 상의 파라미터를 그대로 모델링합니다.
    @Query('pageNo') String pageNo = '1',
    @Query('numOfRows') String numOfRows = '100',
    @Query('type') String type = 'json',
  });
}
