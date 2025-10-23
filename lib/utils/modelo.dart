// lib/utils/modelo.dart
import 'dart:convert';
import 'package:flutter/foundation.dart';

// =========================
// EXISTING MODELS
// =========================

final String table = 'my_table';

class ModelDataBase {
  static final List<String> values = [
    /// Add all fields
    id, name, age
  ];

  static final String id = 'id';
  static final String age = 'age';
  static final String name = 'name';
}

class Model {
  final int? id; // nullable for optional/empty values
  final int age;
  final String name;

  const Model({
    this.id,
    required this.age,
    required this.name,
  });

  // Copy with overrides without losing current data
  Model copy({
    int? id,
    int? age,
    String? name,
  }) =>
      Model(
        id: id ?? this.id,
        age: age ?? this.age,
        name: name ?? this.name,
      );

  static Model fromJson(Map<String, Object?> json) => Model(
    id: json[ModelDataBase.id] as int?,
    age: json[ModelDataBase.age] as int,
    name: json[ModelDataBase.name] as String,
  );

  Map<String, Object?> toJson() => {
    ModelDataBase.id: id,
    ModelDataBase.name: name,
    ModelDataBase.age: age,
  };
}

// =========================
// VIDEO: TABLE (optional)
// =========================

class VideoDB {
  static const String table = 'videos';

  // flat columns (no nested structures for SQLite)
  static const String id = 'id';
  static const String titulo = 'titulo';
  static const String fuente = 'fuente';
  static const String autor = 'autor';
  static const String urlFuente = 'url_fuente';
  static const String licencia = 'licencia';
  static const String mediaUrl = 'media_url';
  static const String fondoJson = 'fondo_json'; // serialized JSON for background

  static const List<String> values = [
    id,
    titulo,
    fuente,
    autor,
    urlFuente,
    licencia,
    mediaUrl,
    fondoJson,
  ];
}

// =========================
/* Optional background specification coming from the asset JSON.
   If your JSON does not include "fondo", the model falls back to a default,
   and the rest of the app can safely ignore it. */
// =========================

class FondoSpec {
  final String tipo; // "solido" | "gradiente" | "imagen"
  final List<String> colores;
  final String? imagenUrl;
  final double opacidad;
  final double blur;

  const FondoSpec({
    required this.tipo,
    required this.colores,
    this.imagenUrl,
    this.opacidad = 1.0,
    this.blur = 0.0,
  });

  factory FondoSpec.fromMap(Map<String, dynamic>? m) {
    if (m == null) {
      return const FondoSpec(tipo: 'solido', colores: ['#111111', '#111111']);
    }
    return FondoSpec(
      tipo: m['tipo'] ?? 'solido',
      colores: (m['colores'] as List?)?.cast<String>() ?? ['#111111', '#111111'],
      imagenUrl: m['imagen_url'] as String?,
      opacidad: (m['opacidad'] ?? 1.0).toDouble(),
      blur: (m['blur'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() => {
    'tipo': tipo,
    'colores': colores,
    'imagen_url': imagenUrl,
    'opacidad': opacidad,
    'blur': blur,
  };
}

// =========================
// VIDEO ITEM
// =========================

class VideoItem {
  final int id;
  final String titulo;
  final String fuente;
  final String autor;
  final String urlFuente;
  final String licencia;
  final String? mediaUrl; // if present, it is used as the playable URL
  final String? posterUrl; // optional: cover/thumbnail if provided in JSON
  final FondoSpec fondo; // optional (defaults if absent)

  const VideoItem({
    required this.id,
    required this.titulo,
    required this.fuente,
    required this.autor,
    required this.urlFuente,
    required this.licencia,
    this.mediaUrl,
    this.posterUrl,
    required this.fondo,
  });

  // Playable URL (media_url takes precedence when present)
  String get playableUrl =>
      (mediaUrl != null && mediaUrl!.isNotEmpty) ? mediaUrl! : urlFuente;

  VideoItem copyWith({
    int? id,
    String? titulo,
    String? fuente,
    String? autor,
    String? urlFuente,
    String? licencia,
    String? mediaUrl,
    String? posterUrl,
    FondoSpec? fondo,
  }) {
    return VideoItem(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      fuente: fuente ?? this.fuente,
      autor: autor ?? this.autor,
      urlFuente: urlFuente ?? this.urlFuente,
      licencia: licencia ?? this.licencia,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      posterUrl: posterUrl ?? this.posterUrl,
      fondo: fondo ?? this.fondo,
    );
  }

  // --------- Serialization from/to asset JSON ---------

  factory VideoItem.fromAssetJson(Map<String, dynamic> json) => VideoItem(
    id: json['id'] as int,
    titulo: json['titulo'] as String,
    fuente: json['fuente'] as String,
    autor: json['autor'] as String,
    urlFuente: json['url_fuente'] as String,
    licencia: json['licencia'] as String,
    mediaUrl: json['media_url'] as String?, // optional
    posterUrl: json['poster_url'] as String?, // optional
    fondo: FondoSpec.fromMap(json['fondo'] as Map<String, dynamic>?),
  );

  Map<String, dynamic> toAssetJson() => {
    'id': id,
    'titulo': titulo,
    'fuente': fuente,
    'autor': autor,
    'url_fuente': urlFuente,
    'licencia': licencia,
    if (mediaUrl != null) 'media_url': mediaUrl,
    if (posterUrl != null) 'poster_url': posterUrl,
    'fondo': fondo.toMap(),
  };

  // --------- Serialization for SQLite (flattened) ---------
  factory VideoItem.fromDbMap(Map<String, Object?> map) => VideoItem(
    id: map[VideoDB.id] as int,
    titulo: map[VideoDB.titulo] as String,
    fuente: map[VideoDB.fuente] as String,
    autor: map[VideoDB.autor] as String,
    urlFuente: map[VideoDB.urlFuente] as String,
    licencia: map[VideoDB.licencia] as String,
    mediaUrl: map[VideoDB.mediaUrl] as String?,
    posterUrl: null, // persist poster_url only if you add a dedicated column
    fondo: FondoSpec.fromMap(_decodeFondo(map[VideoDB.fondoJson] as String?)),
  );

  Map<String, Object?> toDbMap() => {
    VideoDB.id: id,
    VideoDB.titulo: titulo,
    VideoDB.fuente: fuente,
    VideoDB.autor: autor,
    VideoDB.urlFuente: urlFuente,
    VideoDB.licencia: licencia,
    VideoDB.mediaUrl: mediaUrl,
    VideoDB.fondoJson: jsonEncode(fondo.toMap()),
  };

  static Map<String, dynamic>? _decodeFondo(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (e) {
      if (kDebugMode) {
        // degrade to a safe default background if the format is unexpected
        print('decode fondo_json error: $e');
      }
      return null;
    }
  }

  // Helpers to parse full lists from asset JSON
  static List<VideoItem> listFromAssetJsonString(String raw) =>
      (json.decode(raw) as List)
          .map((e) => VideoItem.fromAssetJson(e as Map<String, dynamic>))
          .toList();
}
