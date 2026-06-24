import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/home/UI/widgets/articles_section.dart';
import 'package:kutu_frontend/features/home/UI/widgets/progress_widget.dart';
import 'package:kutu_frontend/features/product/UI/widgets/for_you_section.dart';
import 'package:kutu_frontend/features/product/UI/widgets/top_products_section.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/core/utils/popup_manager.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final shouldShow = await PopupManager.shouldShowRating();
      if (shouldShow && mounted) {
        await PopupManager.showSkinRatingPopup(context);
      }
    });
  }

  String _getTimeBasedGreeting(BuildContext context) {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return S.of(context).greetingMorning;
    } else if (hour >= 12 && hour < 18) {
      return S.of(context).greetingAfternoon;
    } else if (hour >= 18 && hour < 24) {
      return S.of(context).greetingEvening;
    } else {
      return S.of(context).greetingNight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: BlocBuilder<AccountBloc, AccountState>(
        builder: (context, state) {
          if (state.status == AccountStatus.loading && state.user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final userName = state.user?.username ?? '';
          final greeting = _getTimeBasedGreeting(context);

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text.rich(
                    TextSpan(
                      style: TextStyle(
                        fontSize: 26,
                        color: Theme.of(context).colorScheme.onSurface,
                        height: 1.5,
                      ),
                      children: [
                        TextSpan(
                          text: '$greeting, ',
                          style: const TextStyle(fontWeight: FontWeight.w400),
                        ),
                        TextSpan(
                          text: userName,
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 35),
                const DailyCareWidget(),

                const SizedBox(height: 30),
                const ForYouProductsSection(),

                const SizedBox(height: 30),
                const HomeArticlesSection(),

                const SizedBox(height: 30),
                const TopProductsSection(),
                const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }
}
