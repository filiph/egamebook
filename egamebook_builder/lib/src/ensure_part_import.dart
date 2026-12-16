import 'package:source_gen/source_gen.dart';

void ensurePartImport(
  LibraryReader library,
  String fileName, {
  String extension = '.g.dart',
}) {
  final source = library.element.firstFragment.source;
  if (!source.contents.data.contains("part '$fileName$extension';")) {
    throw InvalidGenerationSourceError(
      "${source.fullName} lacks part directive: "
      "part '$fileName$extension';",
    );
  }
}
