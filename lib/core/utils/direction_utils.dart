class DirectionUtils {
  DirectionUtils._();

  /// 기기의 GPS Heading(0~360도) 정보를 받아, 공공데이터 API에 매핑되는 8방향 문자열로 변환합니다.
  /// API 응답 필드 (nt, ne, et, se, st, sw, wt, nw) 추출 시 사용됩니다.
  static String getDirectionPrefix(double heading) {
    if (heading >= 337.5 || heading < 22.5) return 'nt';
    if (heading >= 22.5 && heading < 67.5) return 'ne';
    if (heading >= 67.5 && heading < 112.5) return 'et';
    if (heading >= 112.5 && heading < 157.5) return 'se';
    if (heading >= 157.5 && heading < 202.5) return 'st';
    if (heading >= 202.5 && heading < 247.5) return 'sw';
    if (heading >= 247.5 && heading < 292.5) return 'wt';
    return 'nw';
  }
}
