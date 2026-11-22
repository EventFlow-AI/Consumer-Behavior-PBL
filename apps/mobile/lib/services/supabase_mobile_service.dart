import 'dart:convert';
import 'dart:io';

class VolunteerProfile {
  final String id;
  final String badgeCode;
  final String name;
  final String roleTitle;
  final String assignedSector;
  final String? phone;
  final bool onDuty;

  const VolunteerProfile({
    required this.id,
    required this.badgeCode,
    required this.name,
    required this.roleTitle,
    required this.assignedSector,
    this.phone,
    required this.onDuty,
  });

  factory VolunteerProfile.fromJson(Map<String, dynamic> json) {
    return VolunteerProfile(
      id: json['id']?.toString() ?? '',
      badgeCode: json['badge_code']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Volunteer',
      roleTitle: json['role_title']?.toString() ?? 'Field Marshal',
      assignedSector: json['assigned_sector']?.toString() ?? 'Sector 4',
      phone: json['phone']?.toString(),
      onDuty: json['on_duty'] == true,
    );
  }
}

class MobileSosAlertItem {
  final String id;
  final String reporterName;
  final String? phone;
  final String alertType;
  final String severity;
  final String title;
  final String description;
  final String sector;
  final String status;
  final String? assignedVolunteer;
  final DateTime createdAt;

  const MobileSosAlertItem({
    required this.id,
    required this.reporterName,
    this.phone,
    required this.alertType,
    required this.severity,
    required this.title,
    required this.description,
    required this.sector,
    required this.status,
    this.assignedVolunteer,
    required this.createdAt,
  });

  factory MobileSosAlertItem.fromJson(Map<String, dynamic> json) {
    return MobileSosAlertItem(
      id: json['id']?.toString() ?? '',
      reporterName: json['reporter_name']?.toString() ?? 'Pilgrim',
      phone: json['phone']?.toString(),
      alertType: json['alert_type']?.toString() ?? 'SOS_ALARM',
      severity: json['severity']?.toString() ?? 'HIGH',
      title: json['title']?.toString() ?? 'Emergency Alert',
      description: json['description']?.toString() ?? '',
      sector: json['sector']?.toString() ?? 'Sector 4',
      status: json['status']?.toString() ?? 'OPEN',
      assignedVolunteer: json['assigned_volunteer']?.toString(),
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}

class MobileFacilityReportItem {
  final String id;
  final String facilityId;
  final String facilityName;
  final String facilityType;
  final String? sector;
  final String issueType;
  final String? reporterPhone;
  final String status;
  final String? handledBy;
  final DateTime createdAt;

  const MobileFacilityReportItem({
    required this.id,
    required this.facilityId,
    required this.facilityName,
    required this.facilityType,
    this.sector,
    required this.issueType,
    this.reporterPhone,
    required this.status,
    this.handledBy,
    required this.createdAt,
  });

  factory MobileFacilityReportItem.fromJson(Map<String, dynamic> json) {
    return MobileFacilityReportItem(
      id: json['id']?.toString() ?? '',
      facilityId: json['facility_id']?.toString() ?? '',
      facilityName: json['facility_name']?.toString() ?? 'Facility',
      facilityType: json['facility_type']?.toString() ?? 'WATER_WC',
      sector: json['sector']?.toString(),
      issueType: json['issue_type']?.toString() ?? 'Issue',
      reporterPhone: json['reporter_phone']?.toString(),
      status: json['status']?.toString() ?? 'OPEN',
      handledBy: json['handled_by']?.toString(),
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}

class MobileQueueGateItem {
  final String id;
  final String name;
  final String sector;
  final String category;
  final int waitMinutes;
  final int walkDistanceMeters;
  final int walkMinutes;
  final int activeLanes;
  final int totalLanes;
  final int throughputPerMin;
  final double capacityRatio;
  final String trend;
  final bool isFastest;
  final bool isRampAccessible;
  final List<String> directions;

  const MobileQueueGateItem({
    required this.id,
    required this.name,
    required this.sector,
    required this.category,
    required this.waitMinutes,
    required this.walkDistanceMeters,
    required this.walkMinutes,
    required this.activeLanes,
    required this.totalLanes,
    required this.throughputPerMin,
    required this.capacityRatio,
    required this.trend,
    required this.isFastest,
    required this.isRampAccessible,
    required this.directions,
  });

  factory MobileQueueGateItem.fromJson(Map<String, dynamic> json) {
    final rawDirs = json['directions'];
    final dirs = rawDirs is List
        ? rawDirs.map((e) => e.toString()).toList()
        : <String>[];

    return MobileQueueGateItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Gate',
      sector: json['sector']?.toString() ?? 'Sector 4',
      category: json['category']?.toString() ?? 'general',
      waitMinutes: (json['wait_minutes'] as num?)?.toInt() ?? 5,
      walkDistanceMeters:
          (json['walk_distance_meters'] as num?)?.toInt() ?? 150,
      walkMinutes: (json['walk_minutes'] as num?)?.toInt() ?? 2,
      activeLanes: (json['active_lanes'] as num?)?.toInt() ?? 1,
      totalLanes: (json['total_lanes'] as num?)?.toInt() ?? 1,
      throughputPerMin: (json['throughput_per_min'] as num?)?.toInt() ?? 40,
      capacityRatio: (json['capacity_ratio'] as num?)?.toDouble() ?? 0.35,
      trend: json['trend']?.toString() ?? 'stable',
      isFastest: json['is_fastest'] == true,
      isRampAccessible: json['is_ramp_accessible'] == true,
      directions: dirs,
    );
  }
}

class FamilyGroupData {
  final String id;
  final String name;
  final String inviteCode;
  final String meetingPointName;
  final String meetingPointLandmark;

  const FamilyGroupData({
    required this.id,
    required this.name,
    required this.inviteCode,
    required this.meetingPointName,
    required this.meetingPointLandmark,
  });

  factory FamilyGroupData.fromJson(Map<String, dynamic> json) {
    return FamilyGroupData(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Family Circle',
      inviteCode: json['invite_code']?.toString() ?? '',
      meetingPointName: json['meeting_point_name']?.toString() ??
          'Sector 4 Main Medical & Info Kiosk',
      meetingPointLandmark: json['meeting_point_landmark']?.toString() ??
          'Next to Big Blue Light Tower #4',
    );
  }
}

class FamilyMemberData {
  final String id;
  final String groupId;
  final String memberName;
  final String relation;
  final String initial;
  final String avatarColor;
  final String? phone;
  final int distanceMeters;
  final double angleDegrees;
  final int batteryPct;
  final bool isSharing;
  final DateTime lastPingAt;

  const FamilyMemberData({
    required this.id,
    required this.groupId,
    required this.memberName,
    required this.relation,
    required this.initial,
    required this.avatarColor,
    this.phone,
    required this.distanceMeters,
    required this.angleDegrees,
    required this.batteryPct,
    required this.isSharing,
    required this.lastPingAt,
  });

  factory FamilyMemberData.fromJson(Map<String, dynamic> json) {
    return FamilyMemberData(
      id: json['id']?.toString() ?? '',
      groupId: json['group_id']?.toString() ?? '',
      memberName: json['member_name']?.toString() ?? 'Member',
      relation: json['relation']?.toString() ?? 'Member',
      initial: json['initial']?.toString() ?? 'M',
      avatarColor: json['avatar_color']?.toString() ?? '#006C4A',
      phone: json['phone']?.toString(),
      distanceMeters: (json['distance_meters'] as num?)?.toInt() ?? 45,
      angleDegrees: (json['angle_degrees'] as num?)?.toDouble() ?? 45,
      batteryPct: (json['battery_pct'] as num?)?.toInt() ?? 85,
      isSharing: json['is_sharing'] != false,
      lastPingAt: DateTime.tryParse(json['last_ping_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}

class FamilyBuzzerData {
  final String id;
  final String groupId;
  final String fromName;
  final String? targetMemberId;
  final String targetName;
  final String message;
  final bool acknowledged;
  final DateTime createdAt;

  const FamilyBuzzerData({
    required this.id,
    required this.groupId,
    required this.fromName,
    this.targetMemberId,
    required this.targetName,
    required this.message,
    required this.acknowledged,
    required this.createdAt,
  });

  factory FamilyBuzzerData.fromJson(Map<String, dynamic> json) {
    return FamilyBuzzerData(
      id: json['id']?.toString() ?? '',
      groupId: json['group_id']?.toString() ?? '',
      fromName: json['from_name']?.toString() ?? 'Family Member',
      targetMemberId: json['target_member_id']?.toString(),
      targetName: json['target_name']?.toString() ?? '',
      message: json['message']?.toString() ?? 'Please check in on Family Radar',
      acknowledged: json['acknowledged'] == true,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}

class MobileAnnouncementItem {
  final String id;
  final String title;
  final String message;
  final String priority;
  final DateTime createdAt;

  const MobileAnnouncementItem({
    required this.id,
    required this.title,
    required this.message,
    required this.priority,
    required this.createdAt,
  });

  factory MobileAnnouncementItem.fromJson(Map<String, dynamic> json) {
    return MobileAnnouncementItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Announcement',
      message: json['message']?.toString() ?? '',
      priority: json['priority']?.toString() ?? 'INFO',
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}

class SupabaseMobileService {
  SupabaseMobileService._();
  static final SupabaseMobileService instance = SupabaseMobileService._();

  static const String _supabaseUrl =
      'https://gydjwmvxxpbistzyrqoz.supabase.co';
  static const String _publishableKey =
      'sb_publishable_QeoHCSo-0nJvI49hXPBzVA_bwTe3moS';

  String currentVisitorName = 'Pilgrim';
  String? currentPhone;

  void setVisitorSession({String? phone, bool isGuest = false}) {
    final trimmed = phone?.trim();
    if (trimmed != null && trimmed.isNotEmpty) {
      currentPhone = trimmed;
      currentVisitorName = isGuest ? 'Pilgrim (Guest)' : 'Pilgrim $trimmed';
    } else {
      currentPhone = null;
      currentVisitorName = isGuest ? 'Pilgrim (Guest)' : 'Pilgrim';
    }
  }

  Future<dynamic> _request(
    String method,
    String path, {
    Object? body,
    bool preferReturn = false,
  }) async {
    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 8);
    try {
      final uri = Uri.parse('$_supabaseUrl/rest/v1/$path');
      final request = await client.openUrl(method, uri).timeout(
            const Duration(seconds: 8),
          );
      request.headers.set('apikey', _publishableKey);
      request.headers.set('Content-Type', 'application/json');
      if (preferReturn) {
        request.headers.set('Prefer', 'return=representation');
      }

      if (body != null) {
        final bytes = utf8.encode(jsonEncode(body));
        request.add(bytes);
      }

      final response = await request.close().timeout(
            const Duration(seconds: 10),
          );
      final responseBody = await utf8.decoder.bind(response).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException(
          'Supabase error (${response.statusCode}): $responseBody',
          uri: uri,
        );
      }
      if (responseBody.trim().isEmpty) {
        return null;
      }
      return jsonDecode(responseBody);
    } finally {
      client.close(force: true);
    }
  }

  Future<String?> createSosAlert({
    required String alertType,
    required String severity,
    required String title,
    required String description,
    String sector = 'Sector 4, North Pathway Ramp (Pole #E-42)',
    double? latitude,
    double? longitude,
  }) async {
    final data = await _request(
      'POST',
      'mobile_sos_alerts',
      preferReturn: true,
      body: {
        'reporter_name': currentVisitorName,
        'phone': currentPhone,
        'alert_type': alertType,
        'severity': severity,
        'title': title,
        'description': description,
        'sector': sector,
        'latitude': ?latitude,
        'longitude': ?longitude,
        'status': 'OPEN',
      },
    );

    if (data is List && data.isNotEmpty && data.first is Map) {
      return (data.first as Map)['id']?.toString();
    }
    return null;
  }

  Future<void> updateSosAlertStatus(
    String id, {
    required String status,
    String? assignedVolunteer,
  }) async {
    await _request(
      'PATCH',
      'mobile_sos_alerts?id=eq.${Uri.encodeComponent(id)}',
      body: {
        'status': status,
        'assigned_volunteer': ?assignedVolunteer,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      },
    );
  }

  Future<List<MobileSosAlertItem>> fetchSosAlerts() async {
    final data = await _request(
      'GET',
      'mobile_sos_alerts?select=*&order=created_at.desc',
    );
    if (data is! List) return const [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MobileSosAlertItem.fromJson)
        .toList();
  }

  Future<void> createFacilityReport({
    required String facilityId,
    required String facilityName,
    required String facilityType,
    String? sector,
    required String issueType,
  }) async {
    await _request(
      'POST',
      'mobile_facility_reports',
      body: {
        'facility_id': facilityId,
        'facility_name': facilityName,
        'facility_type': facilityType,
        'sector': sector,
        'issue_type': issueType,
        'reporter_phone': currentPhone ?? currentVisitorName,
        'status': 'OPEN',
      },
    );
  }

  Future<List<MobileFacilityReportItem>> fetchFacilityReports() async {
    final data = await _request(
      'GET',
      'mobile_facility_reports?select=*&order=created_at.desc',
    );
    if (data is! List) return const [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MobileFacilityReportItem.fromJson)
        .toList();
  }

  Future<void> updateFacilityReportStatus(
    String id, {
    required String status,
    String? handledBy,
  }) async {
    await _request(
      'PATCH',
      'mobile_facility_reports?id=eq.${Uri.encodeComponent(id)}',
      body: {
        'status': status,
        'handled_by': ?handledBy,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      },
    );
  }

  Future<List<MobileQueueGateItem>> fetchQueueGates() async {
    final data = await _request(
      'GET',
      'mobile_queue_gates?select=*&order=wait_minutes.asc',
    );
    if (data is! List) return const [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MobileQueueGateItem.fromJson)
        .toList();
  }

  Future<void> updateQueueGate(
    String id, {
    required int waitMinutes,
    required int activeLanes,
    required String trend,
  }) async {
    final ratio = (waitMinutes / 50.0).clamp(0.05, 1.0);
    await _request(
      'PATCH',
      'mobile_queue_gates?id=eq.${Uri.encodeComponent(id)}',
      body: {
        'wait_minutes': waitMinutes,
        'active_lanes': activeLanes,
        'trend': trend,
        'capacity_ratio': double.parse(ratio.toStringAsFixed(2)),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      },
    );
  }

  Future<void> createQuietReservation({
    required String visitorName,
    required int peopleCount,
    String zoneName = 'Dashashwamedh Sector Amphitheatre',
    String eventTitle = 'Maha Ganga Aarti',
  }) async {
    await _request(
      'POST',
      'mobile_quiet_reservations',
      body: {
        'visitor_name': visitorName,
        'people_count': peopleCount,
        'zone_name': zoneName,
        'event_title': eventTitle,
        'status': 'CONFIRMED',
      },
    );
  }

  Future<VolunteerProfile?> authenticateVolunteer({
    required String badgeCode,
    required String pin,
  }) async {
    final code = badgeCode.trim().toUpperCase();
    final trimmedPin = pin.trim();
    final data = await _request(
      'GET',
      'mobile_volunteers?badge_code=eq.${Uri.encodeComponent(code)}&pin=eq.${Uri.encodeComponent(trimmedPin)}&select=*',
    );
    if (data is List && data.isNotEmpty && data.first is Map<String, dynamic>) {
      return VolunteerProfile.fromJson(data.first as Map<String, dynamic>);
    }
    return null;
  }

  // --- Real-time Multi-Phone Family Tracker Methods ---

  Future<FamilyGroupData?> fetchFamilyGroupByCode(String inviteCode) async {
    final code = inviteCode.trim().toUpperCase();
    final data = await _request(
      'GET',
      'mobile_family_groups?invite_code=eq.${Uri.encodeComponent(code)}&select=*',
    );
    if (data is List && data.isNotEmpty && data.first is Map<String, dynamic>) {
      return FamilyGroupData.fromJson(data.first as Map<String, dynamic>);
    }
    return null;
  }

  Future<FamilyGroupData> createFamilyGroup({
    required String name,
    required String inviteCode,
  }) async {
    final code = inviteCode.trim().toUpperCase();
    final id = 'grp_${DateTime.now().millisecondsSinceEpoch}';
    final data = await _request(
      'POST',
      'mobile_family_groups',
      preferReturn: true,
      body: {
        'id': id,
        'name': name.trim().isEmpty ? 'Family Circle' : name.trim(),
        'invite_code': code,
      },
    );
    if (data is List && data.isNotEmpty && data.first is Map<String, dynamic>) {
      return FamilyGroupData.fromJson(data.first as Map<String, dynamic>);
    }
    return FamilyGroupData(
      id: id,
      name: name,
      inviteCode: code,
      meetingPointName: 'Sector 4 Main Medical & Info Kiosk',
      meetingPointLandmark: 'Next to Big Blue Light Tower #4',
    );
  }

  Future<List<FamilyMemberData>> fetchFamilyMembers(String groupId) async {
    final data = await _request(
      'GET',
      'mobile_family_members?group_id=eq.${Uri.encodeComponent(groupId)}&select=*&order=last_ping_at.desc',
    );
    if (data is! List) return const [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FamilyMemberData.fromJson)
        .toList();
  }

  Future<FamilyMemberData?> upsertSelfIntoGroup({
    required String groupId,
    String? existingMemberId,
    required String memberName,
    required String relation,
    required int distanceMeters,
    required double angleDegrees,
    required bool isSharing,
  }) async {
    final trimmedName = memberName.trim().isEmpty ? 'Me' : memberName.trim();
    final initial = trimmedName[0].toUpperCase();
    final payload = {
      'group_id': groupId,
      'member_name': trimmedName,
      'relation': relation.trim().isEmpty ? 'Member' : relation.trim(),
      'initial': initial,
      'avatar_color': '#0D9488',
      'phone': currentPhone,
      'distance_meters': distanceMeters,
      'angle_degrees': angleDegrees,
      'battery_pct': 86,
      'is_sharing': isSharing,
      'last_ping_at': DateTime.now().toUtc().toIso8601String(),
    };

    if (existingMemberId != null && existingMemberId.isNotEmpty) {
      final updated = await _request(
        'PATCH',
        'mobile_family_members?id=eq.${Uri.encodeComponent(existingMemberId)}',
        preferReturn: true,
        body: payload,
      );
      if (updated is List &&
          updated.isNotEmpty &&
          updated.first is Map<String, dynamic>) {
        return FamilyMemberData.fromJson(updated.first as Map<String, dynamic>);
      }
    }

    final created = await _request(
      'POST',
      'mobile_family_members',
      preferReturn: true,
      body: payload,
    );
    if (created is List &&
        created.isNotEmpty &&
        created.first is Map<String, dynamic>) {
      return FamilyMemberData.fromJson(created.first as Map<String, dynamic>);
    }
    return null;
  }

  Future<void> updateMemberPosition({
    required String memberId,
    required int distanceMeters,
    required double angleDegrees,
    bool? isSharing,
  }) async {
    await _request(
      'PATCH',
      'mobile_family_members?id=eq.${Uri.encodeComponent(memberId)}',
      body: {
        'distance_meters': distanceMeters,
        'angle_degrees': angleDegrees,
        'is_sharing': ?isSharing,
        'last_ping_at': DateTime.now().toUtc().toIso8601String(),
      },
    );
  }

  Future<void> sendFamilyBuzzer({
    required String groupId,
    required String fromName,
    String? targetMemberId,
    required String targetName,
  }) async {
    await _request(
      'POST',
      'mobile_family_buzzers',
      body: {
        'group_id': groupId,
        'from_name': fromName,
        'target_member_id': ?targetMemberId,
        'target_name': targetName,
        'message': '$fromName rang your Family Radar chime!',
        'acknowledged': false,
      },
    );
  }

  Future<List<FamilyBuzzerData>> fetchPendingBuzzers(String groupId) async {
    final data = await _request(
      'GET',
      'mobile_family_buzzers?group_id=eq.${Uri.encodeComponent(groupId)}&acknowledged=eq.false&select=*&order=created_at.desc',
    );
    if (data is! List) return const [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FamilyBuzzerData.fromJson)
        .toList();
  }

  Future<void> acknowledgeBuzzer(String buzzerId) async {
    await _request(
      'PATCH',
      'mobile_family_buzzers?id=eq.${Uri.encodeComponent(buzzerId)}',
      body: {'acknowledged': true},
    );
  }

  Future<MobileSosAlertItem?> fetchSosAlertById(String id) async {
    final data = await _request(
      'GET',
      'mobile_sos_alerts?id=eq.${Uri.encodeComponent(id)}&select=*',
    );
    if (data is List && data.isNotEmpty && data.first is Map<String, dynamic>) {
      return MobileSosAlertItem.fromJson(data.first as Map<String, dynamic>);
    }
    return null;
  }

  Future<List<MobileAnnouncementItem>> fetchActiveAnnouncements() async {
    final data = await _request(
      'GET',
      'mobile_announcements?is_active=eq.true&select=*&order=created_at.desc',
    );
    if (data is! List) return const [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MobileAnnouncementItem.fromJson)
        .toList();
  }
}
