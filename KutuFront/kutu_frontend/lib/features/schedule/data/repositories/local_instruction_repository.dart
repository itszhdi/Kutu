import 'package:kutu_frontend/features/schedule/domain/entities/instruction_block.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class LocalInstructionRepository {
  static StepInstruction? getInstruction(String category) =>
      _build()[category];

  static Map<String, StepInstruction> _build() {
    final s = S.current;

    final creamInstruction = StepInstruction(
      title: s.instructionCreamTitle,
      coverImage: 'assets/images/face_cream.png',
      blocks: [
        HeaderBlock(s.instructionCreamHeader1),
        TextBlock(s.instructionCreamText1),
        ImageBlock('assets/images/cream.png'),
        HeaderBlock(s.instructionCreamHeader2),
        TextBlock(s.instructionCreamText2),
        TextBlock(s.instructionCreamText3),
        HeaderBlock(s.instructionCreamHeader3),
        ImageBlock('assets/images/face.jpg'),
        TextBlock(s.instructionCreamText4),
        TextBlock(s.instructionCreamText5),
        TextBlock(s.instructionCreamText6),
      ],
    );

    return {
      s.categoryCleansing: StepInstruction(
        title: s.instructionCleansingTitle,
        coverImage: 'assets/images/cleasing.jpg',
        blocks: [
          HeaderBlock(s.instructionCleansingHeader1),
          TextBlock(s.instructionCleansingText1),
          VideoBlock('https://www.youtube.com/watch?v=AeXsfB2ud-o'),
          HeaderBlock(s.instructionCleansingHeader2),
          TextBlock(s.instructionCleansingText2),
          TipBlock(s.instructionCleansingTip1),
          TextBlock(s.instructionCleansingText3),
        ],
      ),
      s.categoryToning: StepInstruction(
        title: s.instructionToningTitle,
        coverImage: 'assets/images/toner.jpg',
        blocks: [
          HeaderBlock(s.instructionToningHeader1),
          TextBlock(s.instructionToningText1),
          HeaderBlock(s.instructionToningHeader2),
          ImageBlock('assets/images/toner_fingers.jpg'),
          TextBlock(s.instructionToningText2),
          HeaderBlock(s.instructionToningHeader3),
          ImageBlock('assets/images/toner_disk.png'),
          TextBlock(s.instructionToningText3),
          HeaderBlock(s.instructionToningHeader4),
          ImageBlock('assets/images/toner_mist.jpg'),
          TextBlock(s.instructionToningText4),
          HeaderBlock(s.instructionToningHeader5),
          TextBlock(s.instructionToningText5),
          HeaderBlock(s.instructionToningHeader6),
          TextBlock(s.instructionToningText6),
          TextBlock(s.instructionToningText7),
        ],
      ),
      s.categoryMoisturizing: creamInstruction,
      s.categoryNourishing: creamInstruction,
      s.categorySunProtection: StepInstruction(
        title: s.instructionSunTitle,
        coverImage: 'assets/images/sun_protection.jpg',
        blocks: [
          HeaderBlock(s.instructionSunHeader1),
          TextBlock(s.instructionSunText1),
          TextBlock(s.instructionSunText2),
          HeaderBlock(s.instructionSunHeader2),
          TextBlock(s.instructionSunText3),
          TextBlock(s.instructionSunText4),
          HeaderBlock(s.instructionSunHeader3),
          VideoBlock('https://www.youtube.com/watch?v=9pg-OybGGCc'),
          TipBlock(s.instructionSunTip1),
          TextBlock(s.instructionSunText5),
        ],
      ),
      s.categoryEyeCare: StepInstruction(
        title: s.instructionEyeTitle,
        coverImage: 'assets/images/eyes.jpg',
        blocks: [
          HeaderBlock(s.instructionEyeHeader1),
          TextBlock(s.instructionEyeText1),
          HeaderBlock(s.instructionEyeHeader2),
          TextBlock(s.instructionEyeText2),
          ImageBlock('assets/images/eye_cream.jpg'),
        ],
      ),
      s.categoryAdditionalCare: StepInstruction(
        title: s.instructionAdditionalTitle,
        coverImage: 'assets/images/additional.jpg',
        blocks: [
          HeaderBlock(s.instructionAdditionalHeader1),
          TextBlock(s.instructionAdditionalText1),
          HeaderBlock(s.instructionAdditionalHeader2),
          TextBlock(s.instructionAdditionalText2),
          HeaderBlock(s.instructionAdditionalHeader3),
          TextBlock(s.instructionAdditionalText3),
          HeaderBlock(s.instructionAdditionalHeader4),
          TextBlock(s.instructionAdditionalText4),
        ],
      ),
    };
  }
}
