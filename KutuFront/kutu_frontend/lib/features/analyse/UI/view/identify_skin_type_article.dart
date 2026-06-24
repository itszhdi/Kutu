import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class SkinDeterminationArticle extends StatefulWidget {
  const SkinDeterminationArticle({super.key});

  @override
  State<SkinDeterminationArticle> createState() =>
      _SkinDeterminationArticleState();
}

class _SkinDeterminationArticleState extends State<SkinDeterminationArticle> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 24.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildIntroCard(),
                  const SizedBox(height: 32),

                  _buildSectionTitle(S.of(context).howToDetermineTitle),
                  const SizedBox(height: 16),
                  _buildTestMethodology(),

                  const SizedBox(height: 40),
                  _buildSectionTitle(S.of(context).baseTypesTitle),
                  _buildSubtitle(S.of(context).baseTypesSubtitle),
                  const SizedBox(height: 16),
                  ..._getBaseSkinTypes(),

                  const SizedBox(height: 40),
                  _buildSectionTitle(S.of(context).skinConditionsSection),
                  _buildSubtitle(S.of(context).skinConditionsSubtitle),
                  const SizedBox(height: 16),
                  ..._getSkinConditions(),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    const double extraHeight = 15.0;
    const double expandedHeight = 220.0;
    const double toolbarHeight = kToolbarHeight + extraHeight;

    return SliverLayoutBuilder(
      builder: (BuildContext context, SliverConstraints constraints) {
        final double t =
            (constraints.scrollOffset / (expandedHeight - toolbarHeight)).clamp(
              0.0,
              1.0,
            );
        final bool isCollapsed = t > 0.7;
        final Color contentColor = Color.lerp(
          Theme.of(context).colorScheme.surface,
          Theme.of(context).colorScheme.onSurface,
          t,
        )!;
        final Color appBarBgColor = isCollapsed
            ? Theme.of(context).colorScheme.surface
            : Theme.of(context).colorScheme.onSurface;

        return SliverAppBar(
          expandedHeight: expandedHeight,
          pinned: true,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          backgroundColor: appBarBgColor,
          toolbarHeight: toolbarHeight,
          leadingWidth: 60,

          leading: Container(
            margin: const EdgeInsets.only(left: 20),
            alignment: Alignment.center,
            child: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: 20,
                color: contentColor,
              ),
              onPressed: () => context.pop(),
              style: IconButton.styleFrom(
                padding: EdgeInsets.zero,
                alignment: Alignment.center,
              ),
            ),
          ),

          flexibleSpace: FlexibleSpaceBar(
            centerTitle: true,
            expandedTitleScale: 1.2,
            titlePadding: const EdgeInsetsDirectional.only(
              start: 0,
              bottom: 16,
            ),
            title: Text(
              S.of(context).skinGuideTitle,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: contentColor,
              ),
            ),
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/article_photo.jpg',
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Theme.of(
                          context,
                        ).colorScheme.onSurface.withOpacity(0.3),
                        Theme.of(
                          context,
                        ).colorScheme.onSurface.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildIntroCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: Theme.of(context).colorScheme.error,
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  S.of(context).whyImportantTitle,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            S.of(context).skinGuideIntro,
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildSubtitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: Theme.of(context).colorScheme.outline,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  Widget _buildTestMethodology() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(
                  Icons.timer_outlined,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                SizedBox(width: 10),
                Text(
                  S.of(context).tissueTestTitle,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          _buildStepItem(number: '1', text: S.of(context).tissueTestStep1),
          _buildStepItem(number: '2', text: S.of(context).tissueTestStep2),
          _buildStepItem(number: '3', text: S.of(context).tissueTestStep3),
          _buildStepItem(number: '4', text: S.of(context).tissueTestStep4, isLast: true),
        ],
      ),
    );
  }

  Widget _buildStepItem({
    required String number,
    required String text,
    bool isLast = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurface,
              shape: BoxShape.circle,
            ),
            child: Text(
              number,
              style: TextStyle(
                color: Theme.of(context).colorScheme.surface,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _getBaseSkinTypes() {
    final s = S.of(context);
    return [
      _buildSkinTypeCard(
        title: s.skinNormalTitle,
        shortDescription: s.skinNormalShort,
        assetPath: 'assets/images/skin_normal.jpg',
        icon: Icons.sentiment_satisfied_alt,
        iconColor: Theme.of(context).colorScheme.primary,
        description: s.skinNormalDesc,
        signs: [s.skinNormalSign1, s.skinNormalSign2, s.skinNormalSign3, s.skinNormalSign4, s.skinNormalSign5],
      ),
      _buildSkinTypeCard(
        title: s.skinDryTitle,
        shortDescription: s.skinDryShort,
        assetPath: 'assets/images/skin_dry.jpg',
        icon: Icons.waves,
        iconColor: Theme.of(context).colorScheme.error,
        description: s.skinDryDesc,
        signs: [s.skinDrySign1, s.skinDrySign2, s.skinDrySign3, s.skinDrySign4, s.skinDrySign5],
      ),
      _buildSkinTypeCard(
        title: s.skinOilyTitle,
        shortDescription: s.skinOilyShort,
        assetPath: 'assets/images/skin_oily.jpg',
        icon: Icons.opacity,
        iconColor: Theme.of(context).colorScheme.tertiary,
        description: s.skinOilyDesc,
        signs: [s.skinOilySign1, s.skinOilySign2, s.skinOilySign3, s.skinOilySign4, s.skinOilySign5],
      ),
      _buildSkinTypeCard(
        title: s.skinComboTitle,
        shortDescription: s.skinComboShort,
        assetPath: 'assets/images/skin_combo.jpg',
        icon: Icons.dashboard_outlined,
        iconColor: Theme.of(context).colorScheme.secondary,
        description: s.skinComboDesc,
        signs: [s.skinComboSign1, s.skinComboSign2, s.skinComboSign3, s.skinComboSign4],
      ),
    ];
  }

  List<Widget> _getSkinConditions() {
    final s = S.of(context);
    return [
      _buildSkinTypeCard(
        title: s.skinSensitiveTitle,
        shortDescription: s.skinSensitiveShort,
        icon: Icons.emergency_outlined,
        assetPath: 'assets/images/skin_sensitive.jpg',
        iconColor: Theme.of(context).colorScheme.error,
        description: s.skinSensitiveDesc,
        signs: [s.skinSensitiveSign1, s.skinSensitiveSign2, s.skinSensitiveSign3, s.skinSensitiveSign4],
      ),
      _buildSkinTypeCard(
        title: s.skinDehydratedTitle,
        shortDescription: s.skinDehydratedShort,
        assetPath: 'assets/images/skin_dehidrated.jpg',
        icon: Icons.water_drop_outlined,
        iconColor: Theme.of(context).colorScheme.primary,
        description: s.skinDehydratedDesc,
        signs: [s.skinDehydratedSign1, s.skinDehydratedSign2, s.skinDehydratedSign3, s.skinDehydratedSign4],
      ),
      _buildSkinTypeCard(
        title: s.skinProblematicTitle,
        shortDescription: s.skinProblematicShort,
        assetPath: 'assets/images/skin_acne.jpg',
        icon: Icons.healing_outlined,
        iconColor: Theme.of(context).colorScheme.tertiary,
        description: s.skinProblematicDesc,
        signs: [s.skinProblematicSign1, s.skinProblematicSign2, s.skinProblematicSign3, s.skinProblematicSign4],
      ),
      _buildSkinTypeCard(
        title: s.skinMatureTitle,
        shortDescription: s.skinMatureShort,
        assetPath: 'assets/images/skin_mature.jpg',
        icon: Icons.hourglass_empty,
        iconColor: Theme.of(context).colorScheme.secondary,
        description: s.skinMatureDesc,
        signs: [s.skinMatureSign1, s.skinMatureSign2, s.skinMatureSign3, s.skinMatureSign4],
      ),
    ];
  }

  Widget _buildSkinTypeCard({
    required String title,
    required String shortDescription,
    required IconData icon,
    required String description,
    required List<String> signs,
    String? assetPath,
    Color? color,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (iconColor ?? Theme.of(context).colorScheme.primary)
                  .withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          subtitle: Text(
            shortDescription,
            style: TextStyle(
              fontSize: 13,
              color: Theme.of(context).colorScheme.outline,
              fontWeight: FontWeight.w500,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            if (assetPath != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    assetPath,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 100,
                        color: Theme.of(context).colorScheme.outline,
                        alignment: Alignment.center,
                        child: Text(S.of(context).photoNotFound),
                      );
                    },
                  ),
                ),
              ),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: (iconColor ?? Theme.of(context).colorScheme.onSurface)
                      .withOpacity(0.2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).howToKnowLabel,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: iconColor,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...signs.map(
                    (sign) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 6.0),
                            child: Icon(
                              Icons.check_circle,
                              size: 14,
                              color: iconColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              sign,
                              style: const TextStyle(fontSize: 14, height: 1.3),
                            ),
                          ),
                        ],
                      ),
                    ),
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
