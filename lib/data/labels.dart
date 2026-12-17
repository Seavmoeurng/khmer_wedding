import 'package:flutter/material.dart';

import '../models/attire.dart';
import '../state/app_state.dart';

String categoryLabel(BuildContext c, AttireCategory k) => switch (k) {
  AttireCategory.bride => c.tr('Bride', 'កូនក្រមុំ'),
  AttireCategory.groom => c.tr('Groom', 'កូនកំលោះ'),
  AttireCategory.couple => c.tr('Couple Set', 'ឈុតគូ'),
  AttireCategory.jewelry => c.tr('Jewelry', 'គ្រឿងអលង្ការ'),
  AttireCategory.attendants => c.tr('Bridesmaid/Groomsmen', 'បរិវារ'),
};
