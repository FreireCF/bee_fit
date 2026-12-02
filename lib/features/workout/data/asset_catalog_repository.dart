import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/app_exception.dart';
import '../domain/catalog.dart';
import '../domain/workout_repositories.dart';
import 'dtos/catalog_dto.dart';

part 'asset_catalog_repository.g.dart';

@Riverpod(keepAlive: true)
CatalogRepository catalogRepository(Ref ref) =>
    AssetCatalogRepository(rootBundle);

/// Lê o catálogo empacotado em `assets/catalog/catalog.json` (spec §10.3).
class AssetCatalogRepository implements CatalogRepository {
  AssetCatalogRepository(this._bundle);

  static const String path = 'assets/catalog/catalog.json';

  final AssetBundle _bundle;

  @override
  Future<Catalog> load() async {
    try {
      final raw = await _bundle.loadString(path);
      final json = jsonDecode(raw) as Map<String, dynamic>;
      return CatalogDto.fromJson(json).toEntity();
    } catch (e) {
      throw const UnknownException('Não foi possível carregar os exercícios.');
    }
  }
}
