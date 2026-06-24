class CareSaveRequestItem {
  final int step;
  final int cosmeticId;
  final bool isUserProduct;

  CareSaveRequestItem({
    required this.step,
    required this.cosmeticId,
    this.isUserProduct = false,
  });

  Map<String, dynamic> toJson() => {
    "step": step,
    if (isUserProduct) "user_cosmetic_id": cosmeticId
    else "cosmetic_id": cosmeticId,
  };
}
