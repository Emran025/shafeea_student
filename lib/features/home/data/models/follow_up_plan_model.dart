import 'package:flutter/material.dart';
import 'plan_detail_model.dart';
import '../../domain/entities/follow_up_plan_entity.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/models/tracking_type.dart';
import '../../../../core/models/report_frequency.dart';

@immutable
final class FollowUpPlanModel {
  final String planId;
  final String serverPlanId;
  final Frequency frequency;
  final String? updatedAt;
  final String? createdAt;
  final List<PlanDetailModel> details;

  const FollowUpPlanModel({
    required this.planId,
    required this.frequency,
    required this.serverPlanId,
    this.updatedAt,
    this.createdAt,
    required this.details,
  });

  factory FollowUpPlanModel.fromJson(Map<String, dynamic> json) {
    final detailsListJson = json['details'] as List<dynamic>? ?? [];
    final details = detailsListJson
        .map((dJson) => PlanDetailModel.fromJson(dJson as Map<String, dynamic>))
        .toList();

    final id = (json['planId'] ?? json['id'])?.toString() ?? '0';
    return FollowUpPlanModel(
      planId: id,
      serverPlanId: id,
      frequency: Frequency.fromLabel(json['frequency'] as String? ?? 'daily'),
      updatedAt: json['updatedAt'] as String?,
      createdAt: json['createdAt'] as String?,
      details: details,
    );
  }

  // Factory from multiple database maps (Plan + Details)
  factory FollowUpPlanModel.fromMaps({
    required Map<String, dynamic> planMap,
    required List<Map<String, dynamic>> detailsMaps,
  }) {
    final details = detailsMaps
        .map((map) => PlanDetailModel.fromMap(map))
        .toList();
    return FollowUpPlanModel(
      planId: planMap['uuid'] as String,
      serverPlanId: planMap['server_plan_id'].toString(),
      frequency: Frequency.fromId(planMap['frequency'] as int? ?? 1),

      createdAt: planMap['createdAt'] as String?,
      updatedAt: planMap['updatedAt'] as String?,
      details: details,
    );
  }

  // toMap for the main plan table (_kFollowUpPlansTable)
  Map<String, dynamic> toPlanDbMap(int enrollmentId) {
    return {
      'uuid': planId,
      'server_plan_id': serverPlanId,
      'enrollmentId': enrollmentId,
      'frequency': frequency.id,
      'createdAt': createdAt ?? DateTime.now().toIso8601String(),
      'updatedAt': updatedAt ?? DateTime.now().toIso8601String(),
      'lastModified': DateTime.now().millisecondsSinceEpoch,
      'isDeleted': details.isNotEmpty ? 0 : 1,
    };
  }

  FollowUpPlanEntity toEntity() {
    return FollowUpPlanEntity(
      planId: planId,
      frequency: frequency,
      serverPlanId: serverPlanId,
      updatedAt: updatedAt,
      createdAt: createdAt,
      details: details.map((dModel) => dModel.toEntity()).toList(),
    );
  }

  factory FollowUpPlanModel.fromEntity(FollowUpPlanEntity entity) {
    final details = entity.details
        .map((d) => PlanDetailModel.fromEntity(d))
        .toList();
    return FollowUpPlanModel(
      planId: entity.planId,
      serverPlanId: entity.serverPlanId,
      frequency: entity.frequency,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      details: details,
    );
  }

  // default Follow Up Plan factotry
  factory FollowUpPlanModel.defaultPlan() {
    return FollowUpPlanModel(
      planId: const Uuid().v4(),
      serverPlanId: '0',
      frequency: Frequency.daily,
      updatedAt: DateTime.now().toIso8601String(),
      createdAt: DateTime.now().toIso8601String(),
      details: [
        PlanDetailModel.defaultDetilMemorization(),
        PlanDetailModel.defaultDetilReview(),
        PlanDetailModel.defaultDetilRecitation(),
      ],
    );
  }

  Map<String, dynamic> toJsonForApi(String halaqahId) {
    int? memorizationUnitId;
    int? memorizationAmount;
    bool hasMemorization = false;

    int? reviewUnitId;
    int? reviewAmount;
    bool hasReview = false;

    int? sardUnitId;
    int? sardAmount;
    bool hasSard = false;

    for (final detail in details) {
      if (detail.type == TrackingType.memorization) {
        hasMemorization = true;
        memorizationUnitId = detail.unit.id;
        memorizationAmount = detail.amount;
      } else if (detail.type == TrackingType.review) {
        hasReview = true;
        reviewUnitId = detail.unit.id;
        reviewAmount = detail.amount;
      } else if (detail.type == TrackingType.recitation) {
        hasSard = true;
        sardUnitId = detail.unit.id;
        sardAmount = detail.amount;
      }
    }

    return {
      'name': 'خطة المتابعة الافتراضية',
      'description': 'خطة التقدم الشخصية للطالب',
      'start_date': DateTime.now().toIso8601String().substring(0, 10),
      'end_date': DateTime.now()
          .add(const Duration(days: 365))
          .toIso8601String()
          .substring(0, 10),
      'has_memorization': hasMemorization,
      'memorization_unit_id': memorizationUnitId,
      'memorization_amount': memorizationAmount,
      'has_review': hasReview,
      'review_unit_id': reviewUnitId,
      'review_amount': reviewAmount,
      'has_sard': hasSard,
      'sard_unit_id': sardUnitId,
      'sard_amount': sardAmount,
      'frequency_type_id': frequency.id,
      'halaqah_id': int.tryParse(halaqahId) ?? 0,
    };
  }
}
