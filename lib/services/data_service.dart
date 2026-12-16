import '../models/adhkar_item.dart';
import '../models/dua_item.dart';

class DataService {
  static const List<AdhkarCategory> categories = [
    AdhkarCategory(
      id: 'morning',
      title: 'أذكار الصباح',
      iconName: 'wb_sunny',
      description: 'تُقعد بعد صلاة الفجر',
    ),
    AdhkarCategory(
      id: 'evening',
      title: 'أذكار المساء',
      iconName: 'nights_stay',
      description: 'تُقعد بعد صلاة العصر',
    ),
    AdhkarCategory(
      id: 'sleep',
      title: 'أذكار النوم',
      iconName: 'bedtime',
      description: 'تُقعد عند أخذ مضجع النوم',
    ),
    AdhkarCategory(
      id: 'prayer',
      title: 'أذكار الصلاة',
      iconName: 'self_improvement',
      description: 'ما يقرأ بعد السلام من الصلاة',
    ),
    AdhkarCategory(
      id: 'waking',
      title: 'أذكار الاستيقاظ',
      iconName: 'alarm',
      description: 'عند الاستيقاظ من النوم',
    ),
    AdhkarCategory(
      id: 'mosque',
      title: 'أذكار المسجد',
      iconName: ' mosque',
      description: 'الدخول والخروج من المسجد',
    ),
  ];

  static List<AdhkarItem> getAdhkarForCategory(String categoryId) {
    if (categoryId == 'morning') {
      return [
        const AdhkarItem(
          id: 'm1',
          categoryId: 'morning',
          title: 'آية الكرسي',
          text: 'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تأخذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ...',
          reference: 'البقرة: 255',
          count: 1,
          virtue: 'من قالها حين يصبح أُجير من الجن حتى يُمسي',
        ),
        const AdhkarItem(
          id: 'm2',
          categoryId: 'morning',
          title: 'الإخلاص والمعوذات',
          text: 'قُلْ هُوَ اللَّهُ أَحَدٌ... وقُلْ أَعُوذُ بِرَبِّ الْفَلَقِ... وقُلْ أَعُوذُ بِرَبِّ النَّاسِ',
          reference: 'رواه أبو داود والترمذي',
          count: 3,
          virtue: 'تكفيك من كل شيء',
        ),
        const AdhkarItem(
          id: 'm3',
          categoryId: 'morning',
          title: 'صَبَحْنا وَصَبَحَ المُلْكُ للّه',
          text: 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
          reference: 'صحيح مسلم',
          count: 1,
        ),
        const AdhkarItem(
          id: 'm4',
          categoryId: 'morning',
          title: 'سيد الاستغفار',
          text: 'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ...',
          reference: 'صحيح البخاري',
          count: 1,
          virtue: 'من قالها موقناً بها فمات من يومه دخل الجنة',
        ),
      ];
    } else if (categoryId == 'evening') {
      return [
        const AdhkarItem(
          id: 'e1',
          categoryId: 'evening',
          title: 'آية الكرسي',
          text: 'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ...',
          reference: 'البقرة: 255',
          count: 1,
          virtue: 'من قالها حين يُمسي أُجير من الجن حتى يُصبح',
        ),
        const AdhkarItem(
          id: 'e2',
          categoryId: 'evening',
          title: 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ',
          text: 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ...',
          reference: 'صحيح مسلم',
          count: 1,
        ),
        const AdhkarItem(
          id: 'e3',
          categoryId: 'evening',
          title: 'اللَّهُمَّ بِكَ أَمْسَيْنَا',
          text: 'اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ وَإِلَيْكَ الْمَصِيرُ',
          reference: 'رواه الترمذي',
          count: 1,
        ),
      ];
    } else if (categoryId == 'sleep') {
      return [
        const AdhkarItem(
          id: 's1',
          categoryId: 'sleep',
          title: 'جمع الكفين والنفث فيهما',
          text: 'كان النبي صلى الله عليه وسلم إذا أواى إلى فراشه كل ليلة جمع كفيه ثم نفث فيهما فقرأ فيهما: قل هو الله أحد وقل أعوذ برَب الفلق وقل أعوذ برب الناس...',
          reference: 'صحيح البخاري',
          count: 3,
        ),
        const AdhkarItem(
          id: 's2',
          categoryId: 'sleep',
          title: 'باسمك ربي وضعت جنبي',
          text: 'باسْمِكَ رَبِّي وَضَعْتُ جَنْبِي، وَبِكَ أَرْفَعُهُ، إِنْ أَمْسَكْتَ نَفْسِي فَارْحَمْهَا، وَإِنْ أَرْسَلْتَهَا فَاحْفَظْهَا بِمَا تَحْفَظُ بِهِ عِبَادَكَ الصَّالِحِينَ',
          reference: 'متفق عليه',
          count: 1,
        ),
      ];
    }
    return [
      AdhkarItem(
        id: 'g1',
        categoryId: categoryId,
        title: 'ذكر عام مبارك',
        text: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ',
        reference: 'متفق عليه',
        count: 100,
        virtue: 'كلمتان خفيفستان على اللسان ثقيلتان في الميزان',
      ),
    ];
  }

  static List<DuaItem> getDuas() {
    return const [
      DuaItem(
        id: 'd1',
        title: 'دعاء جامع للخير كله',
        text: 'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
        reference: 'البقرة: 201',
        category: 'القرآن الكريم',
      ),
      DuaItem(
        id: 'd2',
        title: 'دعاء دفع الهم والحزن',
        text: 'اللَّهُمَّ إِنِّي عَبْدُكَ، ابْنُ عَبْدِكَ، ابْنُ أَمَتِكَ، نَاصِيَتِي بِيَدِكَ، مَاضٍ فِيَّ حُكْمُكَ، عَدْلٌ فِيَّ قَضَاؤُكَ...',
        reference: 'رواه أحمد وصححه الألباني',
        category: 'الهم والكرب',
      ),
      DuaItem(
        id: 'd3',
        title: 'دعاء قضاء الدين',
        text: 'اللَّهُمَّ اكْفِنِي بِحَلَالِكَ عَنْ حَرَامِكَ، وَأَغْنِنِي بِفَضْلِكَ عَمَّنْ سِوَاكَ',
        reference: 'رواه الترمذي',
        category: 'الرزق والقضاء',
      ),
      DuaItem(
        id: 'd4',
        title: 'دعاء الثبات على الدين',
        text: 'رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِنْ لَدُنْكَ رَحْمَةً إِنَّكَ أَنْتَ الْوَهَّابُ',
        reference: 'آل عمران: 8',
        category: 'الثبات',
      ),
    ];
  }
}
