sealed class InstructionBlock {}

class HeaderBlock extends InstructionBlock {
  final String text;
  HeaderBlock(this.text);
}

class TextBlock extends InstructionBlock {
  final String text;
  TextBlock(this.text);
}

class ImageBlock extends InstructionBlock {
  final String imageUrl;
  final String? caption;
  ImageBlock(this.imageUrl, {this.caption});
}

class VideoBlock extends InstructionBlock {
  final String videoUrl;
  final String? previewUrl;
  VideoBlock(this.videoUrl, {this.previewUrl});
}

class TipBlock extends InstructionBlock {
  final String text;
  TipBlock(this.text);
}

class StepInstruction {
  final String title;
  final String coverImage;
  final List<InstructionBlock> blocks;

  StepInstruction({
    required this.title,
    required this.coverImage,
    required this.blocks,
  });
}
