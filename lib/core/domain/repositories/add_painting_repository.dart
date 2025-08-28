import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';

abstract class AddPaintingRepository {
  Future<PaintingModel> addPaintings(BuildContext context, FormData painting);
  Future<PaintingModel> updatePaintings(BuildContext context, WidgetRef ref, String paintingCode, String productId, String damageStatus, String franchiseOwner, String paintingSet,int status ,String id);
  Future<List<PaintingModel>> fetchPaintings(BuildContext context,String id);
  Future<List<PaintingModel>> fetchPaintingsForReplacement(BuildContext context,String productId,String franchiseId,DateTime date);
  Future<List<PaintingModel>> fetchFranchisePaintings(BuildContext context,WidgetRef ref,String productId);
}