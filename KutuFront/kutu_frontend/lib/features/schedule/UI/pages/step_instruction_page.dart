import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/schedule/UI/widgets/education_article_widgets.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/features/schedule/UI/widgets/video_player_widget.dart';
import 'package:kutu_frontend/features/schedule/data/repositories/local_instruction_repository.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/instruction_block.dart';

class StepInstructionPage extends StatefulWidget {
  final String categoryName;
  const StepInstructionPage({super.key, required this.categoryName});

  @override
  State<StepInstructionPage> createState() => _StepInstructionPageState();
}

class _StepInstructionPageState extends State<StepInstructionPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final instruction = LocalInstructionRepository.getInstruction(
      widget.categoryName,
    );

    if (instruction == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(S.of(context).instructionNotFound)),
      );
    }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          _buildAppBar(instruction),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 24.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...instruction.blocks.map(
                    (block) => Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: _buildBlock(block),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmartImage(String path) {
    if (path.startsWith('http')) {
      return Image.network(path, fit: BoxFit.cover);
    } else {
      return Image.asset(path, fit: BoxFit.cover);
    }
  }

  Widget _buildAppBar(dynamic instruction) {
    const double expandedHeight = 220.0;
    const double toolbarHeight = kToolbarHeight + 15.0;

    return SliverLayoutBuilder(
      builder: (BuildContext context, constraints) {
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

        return SliverAppBar(
          expandedHeight: expandedHeight,
          pinned: true,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: isCollapsed
              ? Theme.of(context).colorScheme.surface
              : Theme.of(context).colorScheme.onSurface,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, size: 20, color: contentColor),
            onPressed: () => context.pop(),
          ),
          flexibleSpace: FlexibleSpaceBar(
            centerTitle: true,
            title: Text(
              instruction.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: contentColor,
              ),
            ),
            background: Stack(
              fit: StackFit.expand,
              children: [
                _buildSmartImage(instruction.coverImage),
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

  Widget _buildBlock(InstructionBlock block) {
    return switch (block) {
      HeaderBlock b => HeaderBlockWidget(text: b.text),
      TextBlock b => TextBlockWidget(text: b.text),
      TipBlock b => TipBlockWidget(text: b.text),
      VideoBlock b => VideoBlockWidget(url: b.videoUrl),
      ImageBlock b => SmartImageBlockWidget(
        imageUrl: b.imageUrl,
        caption: b.caption,
      ),
    };
  }
}
