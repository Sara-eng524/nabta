import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const NabtaApp());

// ════════════════════════════════════════════════════════════
//  الثوابت: الألوان والصور والعرض المرجعي للتصميم
// ════════════════════════════════════════════════════════════

class AppColors {
  static const bg = Color(0xFFFCF8F2);
  static const green = Color(0xFF2F5D46);
  static const lightGreen = Color(0xFFDCEBDD);
  static const beige = Color(0xFFF4E6D3);
  static const text = Color(0xFF26332C);
  static const muted = Color(0xFF5E6B63);
  static const divider = Color(0x22000000);
}

class AppAssets {
  static const hero = 'assets/images/hero_plant.jpg';
  static const plant1 = 'assets/images/plant_1.jpg';
  static const plant2 = 'assets/images/plant_2.jpg';
  static const plant3 = 'assets/images/plant_3.jpg';
  static const leafLeft = 'assets/images/leaf_left.png';
  static const leafRight = 'assets/images/leaf_right.png';
}

/// الصفحة بتتصمم على عرض 900، ولو الشاشة أصغر (موبايل / إيميوليتر)
/// بتتصغّر بنفس الشكل بالظبط زي الـFigma.
const double kDesignWidth = 900;

// إعدادات تكبير صورة الـ Hero وتحديد مكان التركيز
const double kHeroImageZoom = 1.6;
const Alignment kHeroImageFocus = Alignment(-0.8, -0.8);

// ════════════════════════════════════════════════════════════
//  البيانات (عدّلي النصوص والأسعار من هنا)
// ════════════════════════════════════════════════════════════


class Plant {
  final String name;
  final String price;
  final String image;
  const Plant(this.name, this.price, this.image);
}

// الترتيب: أول عنصر بيظهر على اليمين (الصفحة RTL)
const plants = [
  Plant('الصبار الصغير', '315 ج.م', AppAssets.plant1),
  Plant('نبات اليونس', '315 ج.م', AppAssets.plant2),
  Plant('نبات الثعبان', '215 ج.م', AppAssets.plant3),
];

class Feature {
  final IconData icon;
  final String title;
  final String subtitle;
  const Feature(this.icon, this.title, this.subtitle);
}

const features = [
  Feature(Icons.spa, 'نباتات مناسبة للمبتدئين',
      'اختيارات سهلة العناية ومناسبة لكل بيت.'),
  Feature(Icons.inventory_2, 'تغليف آمن لحد بابك',
      'بنوصّل نباتاتك بعناية وبطريقة تحافظ عليها.'),
  Feature(Icons.favorite, 'إرشادات عناية مع كل طلب',
      'كل نبتة معاها إرشادات بسيطة تساعدك تعتني بيها.'),
];

// ════════════════════════════════════════════════════════════
//  التطبيق
// ════════════════════════════════════════════════════════════

class NabtaApp extends StatelessWidget {
  const NabtaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'نبتة',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green),
        fontFamily: GoogleFonts.cairo().fontFamily,
      ),
      builder: (context, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const HomePage(),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  عناصر مشتركة
// ════════════════════════════════════════════════════════════

/// صندوق بيحدّد أقصى عرض للمحتوى ويتوسّط
class ContentBox extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const ContentBox({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 40, vertical: 44),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: child,
        ),
      ),
    );
  }
}

class PlantImage extends StatelessWidget {
  final String path;
  final BoxFit fit;
  const PlantImage(this.path, {super.key, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => Container(
        color: AppColors.lightGreen,
        child: const Center(
          child: Icon(Icons.local_florist, size: 48, color: AppColors.green),
        ),
      ),
    );
  }
}

class Logo extends StatelessWidget {
  final Color color;
  const Logo({super.key, this.color = AppColors.green});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.eco, color: color, size: 22),
        const SizedBox(width: 6),
        Text(
          'نبتة',
          style: TextStyle(
              color: color, fontSize: 22, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final double vertical;
  const PrimaryButton(this.label,
      {super.key, required this.onPressed, this.vertical = 14});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.green,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 22, vertical: vertical),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
      child: Text(label),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const SecondaryButton(this.label, {super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.green,
        backgroundColor: AppColors.lightGreen,
        side: const BorderSide(color: AppColors.green),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
      child: Text(label),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  const SectionTitle(this.title, {super.key, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
              color: AppColors.green,
              fontSize: 28,
              fontWeight: FontWeight.w800),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.muted, fontSize: 14),
          ),
        ],
      ],
    );
  }
}

// ════════════════════════════════════════════════════════════
//  الصفحة الرئيسية
// ════════════════════════════════════════════════════════════

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _homeKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _plantsKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;

    final nav = NavBar(
      onHome: () => _scrollTo(_homeKey),
      onPlants: () => _scrollTo(_plantsKey),
      onAbout: () => _scrollTo(_aboutKey),
      onContact: () => _scrollTo(_contactKey),
    );
    final hero = KeyedSubtree(
      key: _homeKey,
      child: HeroSection(
        onBrowse: () => _scrollTo(_plantsKey),
        onLearnMore: () => _scrollTo(_aboutKey),
      ),
    );
    final why = KeyedSubtree(key: _aboutKey, child: const WhySection());
    final plantsSection =
    KeyedSubtree(key: _plantsKey, child: const PlantsSection());
    final cta = CtaSection(onBrowse: () => _scrollTo(_plantsKey));
    final footer = KeyedSubtree(
      key: _contactKey,
      child: FooterSection(
        onHome: () => _scrollTo(_homeKey),
        onPlants: () => _scrollTo(_plantsKey),
        onAbout: () => _scrollTo(_aboutKey),
        onContact: () => _scrollTo(_contactKey),
      ),
    );

    // شاشة عريضة (Chrome / ديسكتوب): الصفحة عادية وبتتسكرول
    if (screenWidth >= kDesignWidth) {
      return Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [nav, hero, why, plantsSection, cta, footer],
          ),
        ),
      );
    }

    // شاشة ضيقة (موبايل / إيميوليتر): نفس تصميم الديسكتوب متصغّر،
    // وبنوزّعه على طول الشاشة: النافبار فوق، المحتوى في النص، الفوتر تحت.
    final scale = screenWidth / kDesignWidth;
    final virtualHeight = media.size.height / scale;
    final topInset = media.padding.top / scale + 16;

    return Scaffold(
      body: SingleChildScrollView(
        child: FittedBox(
          fit: BoxFit.fitWidth,
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: kDesignWidth,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: virtualHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(children: [SizedBox(height: topInset), nav]),
                  Column(children: [hero, why, plantsSection, cta]),
                  footer,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  1) Navbar
// ════════════════════════════════════════════════════════════

class NavBar extends StatelessWidget {
  final VoidCallback onHome;
  final VoidCallback onPlants;
  final VoidCallback onAbout;
  final VoidCallback onContact;
  const NavBar({
    super.key,
    required this.onHome,
    required this.onPlants,
    required this.onAbout,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.bg,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
      child: Row(
        children: [
          const Logo(),
          const Spacer(),
          _NavLink('الرئيسية', onHome, active: true),
          _NavLink('النباتات', onPlants),
          _NavLink('عن نبتة', onAbout),
          _NavLink('تواصل معنا', onContact),
          const Spacer(),
          SizedBox(
            height: 38,
            child: PrimaryButton('تصفّح النباتات',
                onPressed: onPlants, vertical: 8),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool active;
  const _NavLink(this.label, this.onTap, {this.active = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: active ? AppColors.green : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: AppColors.text,
              fontSize: 14,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  2) Hero
// ════════════════════════════════════════════════════════════

class HeroSection extends StatelessWidget {
  final VoidCallback onBrowse;
  final VoidCallback onLearnMore;
  const HeroSection(
      {super.key, required this.onBrowse, required this.onLearnMore});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.beige, AppColors.bg],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final imageWidth =
          (constraints.maxWidth * 0.32).clamp(240.0, 460.0).toDouble();
          return Row(
            children: [
              // أول عنصر = اليمين: الصورة ملزوقة في الحافة
              // نفس المساحة بالظبط، بس الصورة متكبّرة جواها (Zoom) عشان الورق يبان
              SizedBox(
                width: imageWidth,
                height: 300,
                child: ClipRect(
                  child: Transform.scale(
                    scale: kHeroImageZoom,
                    alignment: kHeroImageFocus,
                    child: const PlantImage(AppAssets.hero),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'خلّي بيتك أهدى وأخضر',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.green,
                            fontSize: 42,
                            fontWeight: FontWeight.w800,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'نباتات منزلية مختارة بعناية، مناسبة للمبتدئين وسهلة العناية',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 17,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            PrimaryButton('تصفّح النباتات', onPressed: onBrowse),
                            SecondaryButton('اعرف أكثر',
                                onPressed: onLearnMore),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  3) ليه تختار نبتة؟
// ════════════════════════════════════════════════════════════

class WhySection extends StatelessWidget {
  const WhySection({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentBox(
      child: Column(
        children: [
          const Icon(Icons.eco, color: AppColors.green, size: 26),
          const SizedBox(height: 8),
          const SectionTitle('ليه تختار نبتة؟'),
          const SizedBox(height: 28),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              for (var i = 0; i < features.length; i++) ...[
                if (i > 0)
                  Container(
                    width: 1,
                    height: 70,
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    color: AppColors.divider,
                  ),
                Expanded(child: _FeatureCard(features[i])),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final Feature feature;
  const _FeatureCard(this.feature);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.lightGreen,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(feature.icon, color: AppColors.green, size: 28),
          const SizedBox(height: 10),
          Text(
            feature.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.green,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            feature.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: AppColors.muted, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  4) أشهر النباتات
// ════════════════════════════════════════════════════════════

class PlantsSection extends StatelessWidget {
  const PlantsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentBox(
      child: Column(
        children: [
          const SectionTitle('أشهر النباتات',
              subtitle: 'اختيارات مختارة بعناية لجمال منزلك'),
          const SizedBox(height: 28),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < plants.length; i++) ...[
                if (i > 0) const SizedBox(width: 20),
                Expanded(child: _PlantCard(plants[i])),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _PlantCard extends StatelessWidget {
  final Plant plant;
  const _PlantCard(this.plant);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: AppColors.lightGreen,
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: PlantImage(plant.image),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.name,
                    style: const TextStyle(
                      color: AppColors.green,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        plant.price,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('تمت إضافة ${plant.name} للسلة'),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: AppColors.green,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(
                            Icons.add_shopping_cart,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  5) CTA (مستعد تضيف لمسة خضرا؟)
// ════════════════════════════════════════════════════════════

class CtaSection extends StatelessWidget {
  final VoidCallback onBrowse;
  const CtaSection({super.key, required this.onBrowse});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          const Positioned(
            left: 0,
            bottom: 0,
            child: SizedBox(
              width: 140,
              child: Image(
                image: AssetImage(AppAssets.leafLeft),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const Positioned(
            right: 0,
            bottom: 0,
            child: SizedBox(
              width: 140,
              child: Image(
                image: AssetImage(AppAssets.leafRight),
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
            child: Center(
              child: Column(
                children: [
                  const Text(
                    'مستعد تضيف لمسة خضرا لبيتك؟',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.green,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'اكتشف المزيد من النباتات وتصفّح من خياراتنا المتنوعة',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.muted, fontSize: 14),
                  ),
                  const SizedBox(height: 20),
                  PrimaryButton('شوف كل النباتات', onPressed: onBrowse),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  6) Footer
// ════════════════════════════════════════════════════════════

class FooterSection extends StatelessWidget {
  final VoidCallback onHome;
  final VoidCallback onPlants;
  final VoidCallback onAbout;
  final VoidCallback onContact;
  const FooterSection({
    super.key,
    required this.onHome,
    required this.onPlants,
    required this.onAbout,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.green,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // أول عنصر = اليمين: الأيقونات
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.camera_alt_outlined, color: Colors.white, size: 20),
              SizedBox(width: 12),
              Icon(Icons.mail_outline, color: Colors.white, size: 20),
              SizedBox(width: 12),
              Icon(Icons.facebook, color: Colors.white, size: 20),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _FooterLink('الرئيسية', onHome),
                  _FooterLink('النباتات', onPlants),
                  _FooterLink('عن نبتة', onAbout),
                  _FooterLink('تواصل معنا', onContact),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                '© 2026 نبتة — جميع الحقوق محفوظة',
                style: TextStyle(color: Color(0xB3FFFFFF), fontSize: 11),
              ),
            ],
          ),
          // آخر عنصر = الشمال: اللوجو
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Logo(color: Colors.white),
              SizedBox(height: 4),
              Text(
                'نباتات بسيطة لحياة أهدى',
                style: TextStyle(color: Color(0xCCFFFFFF), fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _FooterLink(this.label, this.onTap);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 13),
        ),
      ),
    );
  }
}
