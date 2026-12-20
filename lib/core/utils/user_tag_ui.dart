import 'package:material_ui/material_ui.dart';

import '../../data/models/models.dart';

/// Domain modelini UI detaylarından (ikon, renk, Türkçe metin) ayrı tutuyoruz.
extension UserTagUi on UserTag {
  String get label => switch (this) {
        UserTag.loved => 'Sevdim',
        UserTag.okay => 'İdare Eder',
        UserTag.disliked => 'Sevmedim',
        UserTag.skippable => 'Story İçin Gereksiz',
        UserTag.standalone => 'Bağımsız Yapım',
      };

  IconData get icon => switch (this) {
        UserTag.loved => Icons.thumb_up,
        UserTag.okay => Icons.sentiment_neutral,
        UserTag.disliked => Icons.thumb_down,
        UserTag.skippable => Icons.skip_next,
        UserTag.standalone => Icons.link_off,
      };

  Color get color => switch (this) {
        UserTag.loved => Colors.pinkAccent,
        UserTag.okay => Colors.amber,
        UserTag.disliked => Colors.orange,
        UserTag.skippable => Colors.blueGrey,
        UserTag.standalone => Colors.teal,
      };
}
