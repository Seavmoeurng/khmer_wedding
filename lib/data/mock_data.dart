import 'package:flutter/material.dart';

import '../models/attire.dart';
import '../models/bi.dart';
import '../models/ceremony.dart';

const _img = 'assets/images/';

const _colors = <ColorVariant>[
  ColorVariant(Bi('Royal Red', 'ក្រហមរាជ'), Color(0xFF9B1B30)),
  ColorVariant(Bi('Emerald Green', 'បៃតងមរកត'), Color(0xFF0B6E4F)),
  ColorVariant(Bi('Antique Gold', 'មាសបុរាណ'), Color(0xFFC8A24A)),
  ColorVariant(Bi('Blush Pink', 'ផ្កាឈូកស្រាល'), Color(0xFFE8A9B5)),
];

const branches = <Bi>[
  Bi('Phnom Penh · Riverside', 'ភ្នំពេញ · មាត់ទន្លេ'),
  Bi('Siem Reap · Old Market', 'សៀមរាប · ផ្សាររលំ'),
  Bi('Battambang · City Center', 'បាត់ដំបង · កណ្តាលក្រុង'),
];

const ceremonies = <Ceremony>[
  Ceremony(
    id: 'soth_mon',
    step: 1,
    name: Bi('Soth Mon', 'សូត្រមន្ត'),
    image: '${_img}soth_mon.jpg',
    time: Bi('Early morning · 6:30 AM', 'ព្រឹកព្រហាម · ម៉ោង ៦:៣០'),
    summary: Bi(
      'Monk blessing & holy water',
      'ព្រះសង្ឃសូត្រមន្ត និងប្រោះទឹកព្រះបរិត្ត',
    ),
    meaning: Bi(
      'Monks chant Buddhist verses and sprinkle lustral water, inviting protection, health and a harmonious marriage before the day begins.',
      'ព្រះសង្ឃសូត្រមន្តនិងប្រោះទឹកព្រះបរិត្ត ដើម្បីសូមសិរីមង្គល សុខភាព និងភាពសុខដុមរមនាក្នុងជីវិតគូ។',
    ),
  ),
  Ceremony(
    id: 'hae_chom_noun',
    step: 2,
    name: Bi('Hae Chom Noun', 'ហែជំនូន'),
    image: '${_img}hae_chom_noun.jpg',
    time: Bi('Morning · 8:00 AM', 'ព្រឹក · ម៉ោង ៨:០០'),
    summary: Bi(
      'Groom\'s gift procession with fruits & Num Ansom',
      'ក្បួនហែជំនូនកូនកំលោះ ផ្លែឈើ និងនំអន្សម',
    ),
    meaning: Bi(
      'Relatives carry decorated trays of fruit, sweets and Num Ansom to the bride\'s home with music and dance, showing the groom\'s respect and generosity.',
      'ញាតិមិត្តលីសែងចានជំនូន ផ្លែឈើ នំអន្សម ទៅផ្ទះកូនក្រមុំ ជាមួយភ្លេងនិងរបាំ ដើម្បីបង្ហាញការគោរពនិងសទ្ធាពីកូនកំលោះ។',
    ),
  ),
  Ceremony(
    id: 'sien_doan_taa',
    step: 3,
    name: Bi('Sien Doan Taa', 'សែនដូនតា'),
    image: '${_img}sien_doan_taa.jpg',
    time: Bi('Morning · 9:00 AM', 'ព្រឹក · ម៉ោង ៩:០០'),
    summary: Bi('Ancestor tea ceremony', 'ពិធីសែនដូនតា និងថ្វាយតែដល់បុព្វបុរស'),
    meaning: Bi(
      'The couple offers tea, food and incense to ancestors, asking for their blessing and informing them of the union.',
      'គូស្វាមីភរិយាថ្វាយតែ អាហារ និងធូបទៀនដល់បុព្វបុរស ដើម្បីសូមពរនិងជម្រាបអំពីអាពាហ៍ពិពាហ៍។',
    ),
  ),
  Ceremony(
    id: 'bang_chhat',
    step: 4,
    name: Bi('Bang Chhat Madaiy', 'បាំងឆត្រម្តាយ'),
    image: '${_img}bang_chhat_madaiy.jpg',
    time: Bi('Late morning · 10:00 AM', 'ព្រឹកស្រាង · ម៉ោង ១០:០០'),
    summary: Bi('Holding umbrellas for parents', 'កូនបាំងឆត្រឱ្យម្តាយឪពុក'),
    meaning: Bi(
      'The couple shelters their parents beneath ceremonial umbrellas, a gesture of gratitude for raising them.',
      'កូនបាំងឆត្រឱ្យឪពុកម្តាយ ជាសញ្ញាកតញ្ញូចំពោះការចិញ្ចឹមបីបាច់។',
    ),
  ),
  Ceremony(
    id: 'kat_sak',
    step: 5,
    name: Bi('Kat Sak', 'កាត់សក់បង្កក់សិរី'),
    image: '${_img}kat_sak.jpg',
    time: Bi('Midday · 11:00 AM', 'ថ្ងៃត្រង់ · ម៉ោង ១១:០០'),
    summary: Bi('Symbolic hair-cutting', 'ពិធីកាត់សក់និមិត្តរូប'),
    meaning: Bi(
      'Elders trim a lock of the couple\'s hair to remove bad luck and welcome a new life together, accompanied by blessings and Khmer music.',
      'ចាស់ទុំកាត់សក់បន្តិចបន្តួចរបស់គូស្វាមីភរិយា ដើម្បីបំបាត់អសិរីមង្គលនិងស្វាគមន៍ជីវិតថ្មី។',
    ),
  ),
  Ceremony(
    id: 'sompeas_ptem',
    step: 6,
    name: Bi('Sompeas Ptem', 'សំពះផ្ទឹម · ចងដៃ'),
    image: '${_img}couple_sompeas_ptem.jpg',
    time: Bi('Early afternoon · 1:00 PM', 'រសៀល · ម៉ោង ១:០០'),
    summary: Bi(
      'Knot-tying with red/white strings & Pka Sla',
      'ចងដៃដោយខ្សែក្រហម-ស និងផ្កាស្លា',
    ),
    meaning: Bi(
      'Red and white cotton strings are tied around the couple\'s wrists while Pka Sla palm flowers are offered, binding their destinies together.',
      'ខ្សែបូរក្រហមនិងសចងដៃគូស្វាមីភរិយា ជាមួយផ្កាស្លា ជាសញ្ញានៃការភ្ជាប់វាសនាជាមួយគ្នា។',
    ),
  ),
  Ceremony(
    id: 'bongvul_pbopul',
    step: 7,
    name: Bi('Bongvul Pbopul', 'បង្វិលពពិល'),
    image: '${_img}bongvul_pbopul.jpg',
    time: Bi('Afternoon · 3:00 PM', 'រសៀល · ម៉ោង ៣:០០'),
    summary: Bi(
      'Seven-circle candle blessing by married couples',
      'គូរៀបការបង្វិលទៀនប្រាំពីរជុំ',
    ),
    meaning: Bi(
      'Happily married couples pass a lit candle around the pair seven times, wafting its blessing toward them for a bright, lasting marriage.',
      'គូរៀបការមានសុភមង្គលបង្វិលទៀនជុំវិញគូថ្មីប្រាំពីរជុំ សូមឱ្យជីវិតគូភ្លឺស្វាងនិងស្ថិតស្ថេរ។',
    ),
  ),
  Ceremony(
    id: 'reception',
    step: 8,
    name: Bi('Reception', 'ជប់លៀង'),
    image: '${_img}reception.jpg',
    time: Bi('Evening · 6:00 PM', 'ល្ងាច · ម៉ោង ៦:០០'),
    summary: Bi(
      'Evening banquet & Romvong circle dance',
      'ពិធីជប់លៀង និងរាំវង់',
    ),
    meaning: Bi(
      'The couple greets guests table by table over a banquet, and everyone joins the graceful Romvong circle dance.',
      'គូថ្មីស្វាគមន៍ភ្ញៀវតាមតុ ហើយគ្រប់គ្នារួមរាំវង់ ជាការបិទបញ្ចប់ពិធីដ៏រីករាយ។',
    ),
  ),
];

const attires = <Attire>[
  Attire(
    id: 'bride_gold',
    name: Bi('Royal Gold Bridal Set', 'ឈុតកូនក្រមុំមាសរាជ'),
    category: AttireCategory.bride,
    images: ['${_img}bride_gold.jpg', '${_img}bongvul_pbopul.jpg'],
    fabric: Bi('Handwoven Silk / ហូល', 'សូត្រត្បាញដៃ ហូល'),
    description: Bi(
      'A regal bridal ensemble of gold-brocade silk inspired by the Angkorian court, worn for the main ceremonies and portraits.',
      'ឈុតកូនក្រមុំសូត្រប៉ាក់មាស ទទួលឥទ្ធិពលពីរាជសំណាក់អង្គរ សម្រាប់ពិធីសំខាន់ៗនិងថតរូប។',
    ),
    pricePerSet: 180,
    rating: 4.9,
    reviews: 126,
    stock: 4,
    colors: _colors,
    ceremonyIds: ['sompeas_ptem', 'kat_sak', 'bongvul_pbopul'],
    included: [
      Bi('Sampot Hol', 'សំពត់ហូល'),
      Bi('Sbay (shawl)', 'ស្បៃ'),
      Bi('Gold Belt', 'ខ្សែក្រវ៉ាត់មាស'),
      Bi('Mokot Crown', 'មកុដ'),
      Bi('Necklace & Bracelets', 'ខ្សែក និងកងដៃ'),
    ],
  ),
  Attire(
    id: 'groom_chang_kben',
    name: Bi('Groom Chang Kben Set', 'ឈុតកូនកំលោះសំពត់ចងក្បិន'),
    category: AttireCategory.groom,
    images: ['${_img}groom_chang_kben.jpg', '${_img}couple_sompeas_ptem.jpg'],
    fabric: Bi('Silk Brocade / សូត្រប៉ាក់', 'សូត្រប៉ាក់មាស'),
    description: Bi(
      'The classic groom outfit: sampot draped in chang kben style with an embroidered silk jacket.',
      'ឈុតកូនកំលោះបែបបុរាណ៖ សំពត់ចងក្បិន និងអាវក្រៅសូត្រប៉ាក់។',
    ),
    pricePerSet: 120,
    rating: 4.8,
    reviews: 98,
    stock: 6,
    colors: _colors,
    ceremonyIds: ['hae_chom_noun', 'sompeas_ptem', 'soth_mon'],
    included: [
      Bi('Sampot Chang Kben', 'សំពត់ចងក្បិន'),
      Bi('Embroidered Jacket', 'អាវក្រៅប៉ាក់'),
      Bi('Gold Sash', 'ក្រវ៉ាត់មាស'),
      Bi('Head Ornament', 'គ្រឿងលម្អក្បាល'),
    ],
  ),
  Attire(
    id: 'couple_sompeas_ptem',
    name: Bi('Matching Couple Knot-Tying Set', 'ឈុតគូសំពះផ្ទឹម'),
    category: AttireCategory.couple,
    images: ['${_img}couple_sompeas_ptem.jpg', '${_img}bride_gold.jpg'],
    fabric: Bi('Handwoven Silk / ហូល', 'សូត្រត្បាញដៃ ហូល'),
    description: Bi(
      'Coordinated bride and groom silk outfits in matching colors for the Sompeas Ptem knot-tying rite.',
      'ឈុតកូនក្រមុំនិងកូនកំលោះពណ៌ដូចគ្នា សម្រាប់ពិធីសំពះផ្ទឹមចងដៃ។',
    ),
    pricePerSet: 270,
    rating: 5.0,
    reviews: 74,
    stock: 3,
    colors: _colors,
    ceremonyIds: ['sompeas_ptem', 'bongvul_pbopul'],
    included: [
      Bi('Bride Silk Set', 'ឈុតកូនក្រមុំ'),
      Bi('Groom Silk Set', 'ឈុតកូនកំលោះ'),
      Bi('Matching Sashes', 'ស្បៃគូ'),
      Bi('Ceremonial Cord', 'ខ្សែចងដៃ'),
    ],
  ),
  Attire(
    id: 'mokot_crown',
    name: Bi('Golden Mokot Crown & Jewelry', 'មកុដមាស និងគ្រឿងអលង្ការ'),
    category: AttireCategory.jewelry,
    images: ['${_img}bongvul_pbopul.jpg', '${_img}bride_gold.jpg'],
    fabric: Bi('Gilded Brass / លង្ហិនស្រោបមាស', 'លង្ហិនស្រោបមាស'),
    description: Bi(
      'A kbach-engraved crown with necklace, armlets and earrings that complete any bridal look.',
      'មកុដឆ្លាក់ក្បាច់ខ្មែរ ជាមួយខ្សែក ក្រវិល និងកងដៃ បំពេញសម្រស់កូនក្រមុំ។',
    ),
    pricePerSet: 95,
    rating: 4.7,
    reviews: 61,
    stock: 8,
    colors: _colors,
    ceremonyIds: ['kat_sak', 'sompeas_ptem', 'reception'],
    included: [
      Bi('Mokot Crown', 'មកុដ'),
      Bi('Necklace', 'ខ្សែក'),
      Bi('Earrings', 'ក្រវិល'),
      Bi('Armlets', 'កងដៃ'),
    ],
  ),
  Attire(
    id: 'morning_bride',
    name: Bi('Morning Ceremony Bride Set', 'ឈុតកូនក្រមុំពិធីព្រឹក'),
    category: AttireCategory.bride,
    images: ['${_img}soth_mon.jpg', '${_img}bride_gold.jpg'],
    fabric: Bi('Light Silk / សូត្រស្រាល', 'សូត្រស្រាល'),
    description: Bi(
      'Soft, modest silk in gentle tones, ideal for monk blessings and the morning procession.',
      'សូត្រស្រាលពណ៌ទន់ ស័ក្តិសមសម្រាប់ពិធីសូត្រមន្តនិងក្បួនហែព្រឹក។',
    ),
    pricePerSet: 110,
    rating: 4.6,
    reviews: 45,
    stock: 5,
    colors: _colors,
    ceremonyIds: ['soth_mon', 'hae_chom_noun', 'sien_doan_taa'],
    included: [
      Bi('Sampot', 'សំពត់'),
      Bi('Sbay', 'ស្បៃ'),
      Bi('Silk Blouse', 'អាវសូត្រ'),
      Bi('Flower Hairpiece', 'គ្រឿងលម្អសក់ផ្កា'),
    ],
  ),
  Attire(
    id: 'bridesmaid_set',
    name: Bi('Bridesmaid & Groomsmen Set', 'ឈុតបរិវារកូនក្រមុំ កូនកំលោះ'),
    category: AttireCategory.attendants,
    images: ['${_img}hae_chom_noun.jpg', '${_img}reception.jpg'],
    fabric: Bi('Polished Cotton-Silk / កប្បាស-សូត្រ', 'កប្បាសលាយសូត្រ'),
    description: Bi(
      'Coordinated outfits for the wedding party, ready for the gift procession and photos.',
      'ឈុតសមរម្យសម្រាប់បរិវារ ស័ក្តិសមសម្រាប់ក្បួនហែនិងថតរូប។',
    ),
    pricePerSet: 60,
    rating: 4.5,
    reviews: 88,
    stock: 20,
    colors: _colors,
    ceremonyIds: ['hae_chom_noun', 'bang_chhat', 'reception'],
    included: [
      Bi('Sampot / Pants', 'សំពត់ / ខោ'),
      Bi('Top / Jacket', 'អាវ'),
      Bi('Sash', 'ស្បៃ'),
    ],
  ),
  Attire(
    id: 'evening_gown',
    name: Bi('Evening Reception Set', 'ឈុតពិធីជប់លៀងពេលល្ងាច'),
    category: AttireCategory.couple,
    images: ['${_img}reception.jpg', '${_img}couple_sompeas_ptem.jpg'],
    fabric: Bi('Satin & Lace / សាតាំង', 'សាតាំងនិងរ៉ូប'),
    description: Bi(
      'A modern, lighter outfit for greeting guests and dancing Romvong into the night.',
      'ឈុតទំនើបស្រាលសម្រាប់ទទួលភ្ញៀវនិងរាំវង់ពេលយប់។',
    ),
    pricePerSet: 140,
    rating: 4.7,
    reviews: 52,
    stock: 0,
    colors: _colors,
    ceremonyIds: ['reception'],
    included: [
      Bi('Gown', 'រ៉ូប'),
      Bi('Suit', 'ឈុតបុរស'),
      Bi('Accessories', 'គ្រឿងលម្អ'),
    ],
  ),
];

Attire attireById(String id) => attires.firstWhere((a) => a.id == id);
Ceremony ceremonyById(String id) => ceremonies.firstWhere((c) => c.id == id);

class Collection {
  final Bi title;
  final Bi subtitle;
  final String image;
  final String attireId;
  const Collection(this.title, this.subtitle, this.image, this.attireId);
}

const collections = <Collection>[
  Collection(
    Bi('Golden Royal Silk Set', 'ឈុតសូត្រមាសរាជ'),
    Bi('Seasonal collection', 'បណ្តុំប្រចាំរដូវ'),
    '${_img}bride_gold.jpg',
    'bride_gold',
  ),
  Collection(
    Bi('Morning Ceremony Collection', 'បណ្តុំពិធីព្រឹក'),
    Bi('Soft silks for monk blessings', 'សូត្រទន់សម្រាប់សូត្រមន្ត'),
    '${_img}soth_mon.jpg',
    'morning_bride',
  ),
  Collection(
    Bi('Couple Knot-Tying Edit', 'បណ្តុំគូសំពះផ្ទឹម'),
    Bi('Matching sets for two', 'ឈុតគូដូចគ្នា'),
    '${_img}couple_sompeas_ptem.jpg',
    'couple_sompeas_ptem',
  ),
];
