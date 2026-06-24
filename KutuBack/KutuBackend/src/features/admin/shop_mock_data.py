"""
Mock cosmetics shop data for bulk import simulation.
"""

SHOP_DISPLAY_NAMES: dict[str, dict[str, str]] = {
    "shop_1": {"ru": "Золотое яблоко", "en": "Golden Apple", "kk": "Altyn alma"},
    "shop_2": {"ru": "Diona", "en": "Diona", "kk": "Diona"},
    "shop_3": {"ru": "Л’Этуаль", "en": "L’Étoile", "kk": "L’Étoile"},
}

_SHOP_1_PRODUCTS = [
    {
        "product_name": "Bioderma Sensibio Гель для умывания",
        "composition": "Aqua/water/eau, Sodium Cocoamphoacetate, Propanediol, Sodium Lauroyl Sarcosinate, Citric Acid, Coco-glucoside, Glyceryl Oleate, Sodium Citrate, Peg-90 Glyceryl Isostearate, Mannitol, Xylitol, Laureth-2, Rhamnose, Fructooligosaccharides, Tocopherol, Hydrogenated Palm Glycerides Citrate, Lecithin, Ascorbyl Palmitate. [bi 722].",
        "description": "Bioderma Sensibio Гель для умывания – нежное очищение для чувствительной и реактивной кожи, склонной к покраснениям и раздражениям. Формула на основе мягких ПАВ эффективно удаляет загрязнения и макияж, не нарушая гидролипидный барьер кожи. Благодаря успокаивающим компонентам, таким как аллантоин и экстракт огурца, гель снижает дискомфорт, уменьшает ощущение стянутости и восстанавливает баланс кожи. Легкая кремовая текстура превращается в приятную пенку, которая не сушит и не провоцирует чувство жжения даже после смывания. Гель подходит для ежедневного использования утром и вечером, а также в периоды обострения чувствительности. После умывания кожа остается чистой, увлажненной и комфортной, без покраснений. Bioderma Sensibio Гель – идеальное решение для тех, кто ценит бережный уход без компромиссов в эффективности!",
        "usage": """
    1. Нанести на влажную кожу лица, вспенить легкими массажными движениями.
    2. Смыть теплой водой. Использовать утром и/или вечером.
    3. 1-2 нажатия (примерно с горошину). Подходит для чувствительной кожи, не требует дополнительного тонизирования.""",
        "purpose": "Увлажнение и питание",
        "price": 10580,
        "volume": 500,
        "photo": "/static/shops/christina_rose_cover_cream.webp",
        "brand_id": 12,
        "category_id": 1,
        "type_id": 2,
    },
    {
        "product_name": "Постпилинговый защитный крем",
        "composition": "Alaria Esculenta Extract, Aluminum Starch Octenylsuccinate, Ascorbyl Isostearate, Ascorbyl Palmitate, BHT, Butylene Glycol Cocoate, Butyrospermum Parkii Butter, Calendula Officinalis Flower Extract, Caprylyl Glycol, Cetyl Alcohol, CI 77491, CI 77492, CI 77499, CI 77891, Cyclopentasiloxane, Deionized water (Aqua), Glycine Soja (Soybean) Oil, Helianthus Annus Seed Cera, Helianthus Annuus (Sunflower) Seed Oil, Isopropyl Myristate, Mica, Ozokerite, Phenoxyethanol, Retinyl Palmitate, Rhus Verniciflua Peel Cera, Rosa Canina Fruit Oil, Shorea Robusta Resin, Silica, Simmondsia Chinensis (Jojoba) Seed Oil, Stearyl Alcohol, Talc, Tocopherol, Tocopheryl Acetate, Zinc Oxide, Caprylic/Capric Triglyceride, Bisabolol.",
        "description": "Применяй кавер ежедневно не только для маскировки недостатков, но и чтобы смягчить, успокоить, увлажнить кожу и защитить ее от УФ-лучей. После травматичных бьюти-процедур, типа пилинга и “уколов красоты”, кавер создаст на поверхности тонкой, обновленной кожи легкую пленку и защитит от обезвоживания и “негатива” внешней среды. Главный секрет ровного тона – в правильном нанесении: кончиками пальцев на увлажненную кожу, поверх сыворотки или крема. Не тушуйся и хорошо растушуй его!",
        "usage": "Нанести препарат тонким ровным слоем на кожу. При необходимости дополнительно нанести локально на несовершенства кожи похлопывающими движениями.",
        "purpose": "Защита от солнца, увлажнение",
        "price": 28489,
        "volume": 20,
        "photo": "/static/shops/bioderma_sensibio.webp",
        "brand_id": 3,
        "category_id": 5,
        "type_id": 1,
    },
    {
        "product_name": "Ночной восстанавливающий крем для лица",
        "composition": "Water (Aqua); Isononyl Isononanoate; Glycerin; Cetyl Alcohol; Glyceryl Stearate; Glycolic Acid; Cera Alba; Triethanolamine; PEG-40 Stearate; Tocopheryl Acetate; Phenoxyethanol; Sodium PCA; Sodium Lactate; Dimethicone; Sorbitan Tristearate; Caprylyl Glycol; Disodium EDTA; Chlorphenesin; Allantoin; Fragrance (Parfum); Ethylhexylglycerin; Lecithin; Alcohol; Rosa Gallica Flower Extract; Isomalt; Gossypium Herbaceum (Cotton) Extract; Hexyl Cinnamal; Carnosine; Urea; Glycine; Niacinamide; Fructose; Linalool; Terpineol; Hydroxycitronellal; Sodium Benzoate; Inositol; Cinnamyl Alcohol; Tocopherol; Dimethyl Phenethyl Acetate; Cananga Odorata Oil/Extract; Rhododendron Ferrugineum Leaf Cell Culture Extract (Dry); D&C Red NO. 33 (CI 17200); Sodium Metabisulfite; Silybum Marianum Fruit Extract; Citric Acid.",
        "description": "Инновационный крем глубоко увлажняет и обновляет кожу, возвращает ей сияние и эластичность. Гликолевая кислота мягко отшелушивает, улучшая внешний вид и текстуру кожи. Стволовые клетки альпийской розы укрепляют эпидермальный барьер и препятствуют преждевременному старению. Антигликационный комплекс защищает от окислительного стресса и процессов гликации. Экстракт цветков хлопка уменьшает раздражение, успокаивает и питает кожу.",
        "usage": "Нанести небольшое количество продукта на кожу лица, шеи и зоны декольте. Внедрить похлопывающими движениями до полного впитывания. Использовать в вечернее время.",
        "purpose": "Восстановление, увлажнение, питание, отшелушивание",
        "price": 26580,
        "volume": 50,
        "photo": "/static/shops/christina_muse.webp",
        "brand_id": 3,
        "age": 35,
        "category_id": 4,
        "type_id": 1,
    },
    {
        "product_name": "Christina Muse очищающее молочко с экстрактом розы",
        "composition": "Water (Aqua); Isononyl Isononanoate; Propanediol; Cetyl Alcohol; Glyceryl Stearate; PEG-40 Stearate; Stearyl Dimethicone; Phenoxyethanol; Glycerin; Tocopheryl Acetate; Dimethicone; Caffeine; Sorbitan Tristearate; Caprylyl Glycol; Sucrose Palmitate; Octadecene; Hydrolyzed Rice Bran Protein; Allantoin; Sodium Phytate; Xanthan Gum; Isomalt; Ethylhexylglycerin; Glyceryl Linoleate; Carnosine; Alcohol; Rosa Gallica Flower Extract; Citric Acid; Sodium Acetate; Sodium Hyaluronate; Sodium Benzoate; Hydrolyzed Soy Protein; Lycium Barbarum Fruit Extract; Trimethylbenzenepropanol; Isopropyl Alcohol; Cellulose; Rhododendron Ferrugineum Leaf Cell Culture Extract (Dry); Citrus Aurantium Peel Oil; Hexyl Cinnamal; Limonene; Hydroxycitronellal; Tocopherol; Linalool; Hydrolyzed Yeast Protein; N-Prolyl Palmitoyl Tripeptide-56 Acetate; Silybum Marianum Fruit Extract; Sodium Metabisulfite.",
        "description": "Легкое молочко для удаления поверхностных загрязнений и макияжа. Успокаивает, снимает воспаление, делает кожу мягкой и упругой, подготавливает ее к нанесению последующих средств. Экстракт розы в составе – мощный антиоксидант, обладает омолаживающими свойствами. Масло купуасу увлажняет и питает кожу, нейтрализует свободные радикалы. Экстракт цветков хлопка укрепляет барьерную функцию, убирает раздражение. Децилглюкозид – растительное поверхностно-активное вещество, которое способствует очищению кожи без пересушивания.",
        "usage": "Нанести небольшое количество продукта на кожу лица и шеи. Проработать легкими круговыми движениями. Удалить влажными салфетками. Подходит для демакияжа кожи век и губ.",
        "purpose": "Очищение, увлажнение, питание",
        "price": 16957,
        "volume": 300,
        "photo": "/static/shops/christina_muse_milk.webp",
        "brand_id": 3,
        "category_id": 1,
        "type_id": 14,
    },
    {
        "product_name": "OKOLO Пробуждающий крем для глаз",
        "composition": "Aqua/Water/Eau, Lauroyl Lysine, Glycerin, C13-15 Alkane, Propanediol, Squalane, Caprylic/Capric Triglyceride, Pentylene Glycol, Sodium Polyacrylate, Polyglyceryl-6 Oleate, Hydrogenated Polydecene, Potassium Cetyl Phosphate, 1,2-Hexanediol, Hydroxyacetophenone, Ammonium Acryloyldimethyltaurate/VP Copolymer, Polysorbate 20, Tocopheryl Acetate, Sodium Hyaluronate, Parfum (Fragrance), Xanthan Gum, Helianthus Annuus (Sunflower) Seed Oil, Trideceth-6, Tetrasodium Glutamate Diacetate, Butylene Glycol, Synthetic Fluorphlogopite, Ganoderma Lucidum (Mushroom) Extract, Coffea Arabica (Coffee) Seed Extract, Centella Asiatica Leaf Extract, Tin Oxide, Tocopherol, Sodium Benzoate, Potassium Sorbate, Benzyl Alcohol, CI 19140 (Yellow 5), CI 77491 (Iron Oxides), CI 77891 (Titanium Dioxide)",
        "description": """Область вокруг глаз больше всего подвержена изменениям, так как кожа в этой зоне тонкая и деликатная. Из-за обезвоженности и сухости появляются мелкие заломы, а нарушенный режим дня может провоцировать отечность, которая делает взгляд тяжелым и уставшим. Действие крема Eye Wakeup Call направлено на мгновенное увлажнение и придание мягкого сияния за счет фитосквалана из оливок и мелкодисперсных сияющих частиц. Крем равномерно распределяется тонким слоем по зоне вокруг глаз, заполняет мелкие морщинки, образовавшиеся из-за сухости, и повышает эластичность и мягкость. А экстракт зеленого кофе помогает снять отечность, что придает взгляду здоровый и отдохнувший вид.
Основные активы:
• Гиалуроновая кислота — отвечает за глубокое увлажнение и поддержание эластичности деликатной кожи вокруг глаз.
• Экстракт рейши («гриб бессмертия») — обладает антиоксидантными и противовоспалительными свойствами, защищая кожу от внешних воздействий и способствуя восстановлению клеток.
• Экстракт зеленого кофе — помогает уменьшить отечность, стимулирует кровообращение и делает кожу упругой.
• Экстракт центеллы азиатской — обладает регенерирующими и увлажняющими свойствами, стимулирует микроциркуляцию, уменьшая отечность.
• Фитосквалан из оливок — является составляющим компонентом гидролипидного слоя и восстанавливает естественный барьер кожи, обеспечивая ее эластичность и мягкость.
• Светоотражающие частицы визуально осветляют кожу и придают ей естественное сияние.

Полезно знать:
– Увлажняет и придает естественное свечение
– 95% натуральных ингредиентов
– Подходит веганам
– Не тестируется на животных
– Без GMO
– Без парабенов
– Без силиконов

Продукт доступен в формате сменного блока — внутри стеклянной основы рефил, который можно менять без необходимости приобретения новой упаковки.""",
        "usage": "Используйте утром и / или вечером после очищения. Нанесите небольшое количество крема на область вокруг глаз. Аккуратно вбейте подушечками пальцев до полного впитывания.",
        "purpose": "Осветление, восстановление, против признаков старения, увлажнение",
        "price": 12870,
        "volume": 15,
        "age": 35,
        "photo": "/static/shops/okolo_eye_cream.webp",
        "brand_id": 8,
        "category_id": 6,
        "type_id": 1,
    },
    {
        "product_name": "OKOLO Обновляющий пилинг с тремя видами эксфолиантов",
        "composition": "Aqua/Water/Eau, Glycerin, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Glycolic Acid, Sorbitol, Cellulose Acetate, Sodium Hydroxide, Silica , 1,2-Hexanediol, PEG-7 Glyceryl Cocoate, Luffa Cylindrica Fruit Powder, Olive Oil PEG-7 Esters, Lactobacillus/Pumpkin Fruit Ferment Filtrate, Oryza Sativa (Rice) Starch, Polysorbate 60 , Sorbitan Isostearate, Punica Granatum Bark Extract, Butylene Glycol, Caprylyl Glycol, Ascorbyl Tetraisopalmitate, Parfum (Fragrance), Lactobacillus/Punica Granatum Fruit Ferment Extract, CI 77288 (Chromium Oxide Greens), Ethylhexylglycerin, Hydrolyzed Rice Protein, Oryza Sativa (Rice) Bran Oil, Phenoxyethanol, Propanediol, Xanthan Gum, Potassium Sorbate, Sodium Benzoate, Leuconostoc/Radish Root Ferment Filtrate, Lactic Acid, Sodium Magnesium Silicate, Citric Acid, Lactobacillus/Panax Ginseng Root Ferment Filtrate, Lactobacillus/Rice Ferment, Lactobacillus/Soybean Ferment Extract, Saccharomyces/Coix Lacryma-Jobi Ma-Yuen Seed Ferment Filtrate, Saccharomyces/Potato Extract Ferment Filtrate, Brassica Rapa (Turnip) Root Extract",
        "description": """Отшелушивание так же необходимо для красоты и здоровья кожи, как и увлажнение. Если отслужившие клетки не удалить вовремя, поверхность кожи станет неровной, цвет – тусклым, а поры могут забиться. Выручают пилинги нового поколения, в которых идеально сочетаются химическое и физическое отшелушивание.
Домашнее SPA, где можно расслабиться и позаботиться о своей коже – не мечта, а освежающий, не содержащий масел пилинг содержит все лучшее для того, чтобы вернуть коже мягкость, свежесть, гладкость и сияние. За это отвечает беспроигрышное сочетание нежных кислот, растительных энзимов и мягких микрогранул. А поскольку сияния много не бывает, мы добавили в формулу осветляющий, выравнивающий тон актив Holistic Alchemist Complex, волокна люффы и витамин С.

Основные активы:
• Holistic Alchemist Complex – это натуральный ферментированный коктейль, в котором смешаны соя, рис, женьшень, адлай (он же бусенник – тропическое травянистое растение) и картофель. Комплекс выравнивает тон кожи и оказывает укрепляющий эффект.
• Гликолевая и молочная кислоты – бережное химическое отшелушивание без травмирующих кожу частиц для снижения выработки себума (кожного сала) и уменьшения воспалений.
• Натуральные микрогранулы – мягкое механическое удаление мертвых клеток для ровного рельефа кожи и сужения пор.
• Тыква и гранат – дружелюбное обновление с помощью энзимов (они же ферменты – молекулы белка), чтобы не было черных точек и пигментных пятен.""",
        "usage": "Нанесите на чистую влажную кожу лица 1-2 раза в неделю. Массируйте примерно минуту мягкими круговыми движениями. Оставьте ещё на 5 минут. Смойте или удалите мягкой губкой, смоченной в теплой воде. Избегайте области вокруг глаз. Чувствительная кожа? Начните с небольшого количества пилинга один раз в 7-10 дней. Не используйте, если кожа раздражена или повреждена.",
        "purpose": "Осветление, очищение, выравнивание тона",
        "price": 11550,
        "volume": 50,
        "photo": "/static/shops/okolo_piling.webp",
        "brand_id": 8,
        "category_id": 8,
        "type_id": 33,
    },
    {
        "product_name": "Bioderma Крем универсальный для лица и тела",
        "composition": "Aqua/Water/Eau, Paraffinum Liquidum/Mineral Oil/Huile Minerale, Glycerin, Brassica Campestris (Rapeseed) Seed Oil, Sodium Polyacrylate, Pentylene Glycol, Cetearyl Alcohol, 1,2-Hexanediol, Caprylyl Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Sodium Citrate, Xylitol, Cetearyl Glucoside, Mannitol, Tocopherol, Rhamnose, Xylitylglucoside, Helianthus Annuus (Sunflower) Seed Oil, Anhydroxylitol, Niacinamide, Glucose, Fructooligosaccharides, Caprylic/Capric Triglyceride, Laminaria Ochroleuca Extract.",
        "description": """Bioderma Atoderm Crème Ultra – универсальный восстанавливающий крем для очень сухой, атопичной и раздраженной кожи лица и тела.
Этот крем создан для мгновенного увлажнения и длительного комфорта даже самой чувствительной кожи. Его формула с запатентованным комплексом Lipigenium помогает восстановить защитный барьер кожи, уменьшая сухость и чувство стянутости.
Натуральные масла и глицерин в составе обеспечивают интенсивное питание, а антибактериальный компонент D.A.F способствует снижению дискомфорта.

Легкая кремовая текстура приятно распределяется и быстро впитывается, не оставляя липкости или жирного блеска. Крем подходит для всей семьи, включая младенцев с первых дней жизни.
Его можно использовать на лице, руках и теле как для ежедневного ухода, так и в периоды обострения сухости, особенно в холодное время года.

Bioderma Atoderm Crème Ultra – это надежное решение для восстановления и поддержания здоровья очень сухой и чувствительной кожи.""",
        "usage": """
1. Нанести на чистую сухую кожу лица и тела легкими массажными движениями.
2. Использовать утром и/или вечером после водных процедур.
3. 1-2 горошины для лица, для тела – по мере необходимости. Не требует смывания, подходит для очень сухой и чувствительной кожи.""",
        "purpose": "Восстановление, увлажнение, питание, снятие раздражения",
        "price": 6756,
        "volume": 200,
        "photo": "/static/shops/bioderma_atoderm.webp",
        "brand_id": 12,
        "category_id": 3,
        "type_id": 1,
    },
    {
        "product_name": "Bioderma Sebium Гель для умывания",
        "composition": "Aqua/Water/Eau, Sodium Cocoamphoacetate, Sodium Laureth Sulfate, Methylpropanediol, Disodium EDTA, Sodium Chloride, Lactic Acid, Zinc Sulfate, Copper Sulfate, Fragrance (Parfum), Potassium Sorbate, Xylitol, Fructooligosaccharides, Mannitol, Rhamnose, Propylene Glycol, Sodium Hydroxide, Ginkgo Biloba Leaf Extract.",
        "description": """Bioderma Sebium Гель для умывания – мягкое очищение для жирной и проблемной кожи, склонной к несовершенствам и акне.
Формула с комплексом Fluidactiv® нормализует работу сальных желез, уменьшая избыточный блеск и предотвращая появление новых высыпаний. Цинк в составе подсушивает воспаления, а экстракт огурца успокаивает кожу, сохраняя ее увлажненной.
Гель создает легкую пенку, которая тщательно удаляет загрязнения и излишки себума, не нарушая гидролипидный баланс. После умывания кожа остается чистой, матовой, без ощущения стянутости.
Подходит для ежедневного использования утром и вечером.

Предостережения!
Внимание: при беременности и грудном вскармливании рекомендуется использовать с осторожностью.
Не применять при нарушении целостности кожных покровов, в случае выраженного шелушения или повышенной чувствительности кожи.
При использовании средств с кислотами обязательно защищайте кожу от солнца кремом с SPF 30 и выше.
В случае возникновения дискомфорта следует применять продукт реже, чтобы кожа успела привыкнуть к его действию.""",
        "usage": """
1. Нанесите небольшое количество геля (размером с горошину) на влажные ладони и вспеньте.
2. Массирующими движениями распределите по влажной коже лица, избегая области вокруг глаз, затем тщательно смойте водой.
3. Используйте утром и/или вечером. Подходит для жирной и проблемной кожи, эффективно очищает, не пересушивая.""",
        "purpose": "Очищение, против несовершенств",
        "price": 5100,
        "volume": 100,
        "photo": "/static/shops/bioderma_sebium.webp",
        "brand_id": 12,
        "category_id": 1,
        "type_id": 2,
    },
    {
        "product_name": "Bioderma Photoderm Крем против пигментации и морщин SPF50+",
        "composition": "Aqua/water/eau,dibutyl adipate,diethylhexyl butamido triazone,diisopropyl sebacate,butyl methoxydibenzoylmethane, diethylamino hydroxybenzoyl hexyl benzoate,propanediol,bis-ethylhexyloxyphenol methoxyphenyl triazine,glycerin, polyglyceryl-6 stearate,ascorbyl glucoside,1,2-hexanediol,tocopherol, titanium dioxide (ci 77891), c20-22 alkyl phosphate,fragrance (parfum), c20-22 alcohols,sodium hydroxide,polyacrylate crosspolymer-6, polyglyceryl-6 behenate,sodium citrate, xanthan gum,glycine soja (soybean) oil, caprylyl glycol,ectoin, mannitol,xylitol, o-cymen-5-ol,citric acid, rhamnose,asiaticoside, madecassic acid,asiatic acid,sodium lauroyl glutamate, lysine, magnesium chloride, fructooligosaccharides, dicaprylyl carbonate, propylheptyl caprylate, caprylic/capric triglyceride, laminaria ochroleuca extract [bi 481].",
        "description": "Солнцезащитный гель-крем Bioderma Photoderm Spot Age с фактором защиты от UVA, UVB-излучений 50 +. Предотвращает процессы преждевременного старения и помогает предотвратить или уменьшить пигментацию за счет витамина С, а также витамина Е и центеллы азиатской в составе. Помогает бороться со свободными радикалами. Идеальная защита от солнца в городе и база под макияж. Подходит всем типам кожи. Некомедогенно. Подходит для комбинированной, нормальной, сухой и чувствительной кожи лица.",
        "usage": "Наносить плотным слоем на кожу лица и шеи за 20 минут до выхода на улицу. Обновлять каждые полтора-два часа при длительном пребывании на солнце.",
        "purpose": "Защита от солнца, против признаков старения, против пигментных пятен",
        "price": 11022,
        "volume": 40,
        "age": 40,
        "photo": "/static/shops/bioderma_photoderm.webp",
        "brand_id": 12,
        "category_id": 5,
        "type_id": 1,
    },
]

_SHOP_2_PRODUCTS = [
    {
        "product_name": "Aravia Professional Мультифункциональный тоник для лица",
        "composition": "Aqua, Ectoin, Hypochlorous Acid, Sodium Chloride, Magnesium Sulfate, Parfum.",
        "description": """Эффективный успокаивающий SOS – тоник для профессионального и домашнего применения. Разработан на основе комплекса чистой, стабилизированной хлорноватистой кислоты, эктоина и успокаивающего минерального концентрата.

Активные ингредиенты:

— Хлорноватистая кислота 0,02%.
Вещество, которое вырабатывается иммунной системой человека для заживления повреждений и борьбы с микробами.
• Подготавливает кожу к механическим косметологическим процедурам, успокаивает ее и помогает ей быстрее восстановиться после них.
• Убирает покраснения, в том числе акне и постакне, подходит для чувствительной кожи.
• Улучшает текстуру кожи, ускоряет регенерацию от негативных последствий воздействия солнца, холодного воздуха.

— Эктонин.
Натуральный ингредиент, защищающий кожу от негативного влияния окружающей среды.
• Защищает от агрессивных внешних факторов.
• Стабилизирует барьерную функцию кожи, препятствует трансэпидермальной потере влаги.

Biomimetic Care - инновационный метод воздействия на кожу ингредиентами, которые естественным образом присутствуют в коже, такие как: вода, липиды, кислоты, белки, сахара и минеральные соли. Поэтому, ваша кожа находится в гармонии с этими ингредиентами, «принимает» их и знает, как использовать для своей пользы.

Рекомендации для использования:
Профессиональный уход: завершающий уход после салонных процедур (чистки, пилинги, инъекционные процедуры).
Домашний уход: после салонных процедур, ежедневный уход утром и вечером, дополнительно в течение дня.

Протокол программы домашнего ухода:
• Stage 1 Очищение;
• Stage 2 Мультифункциональный SOS-тоник для лица;
• Stage 3 Успокаивающая сыворотка;
• Stage 4 Крем.""",
        "usage": "Распылить SOS-тоник на лицо с расстояния 15-20 см, избегая попадания в глаза. Оставить до полного впитывания.",
        "purpose": "Восстановление, увлажнение, успокаивающее",
        "price": 2695,
        "volume": 100,
        "photo": "/static/shops/aravia_care_saver.webp",
        "brand_id": 1,
        "category_id": 2,
        "type_id": 29,
    },
    {
        "product_name": "Aravia Professional Спрей увлажняющий с гиалуроновой кислотой",
        "composition": "Aqua, Betaine, Glycerin, Urea, Pantenol, Laminaria Digitata Extract, Hydrolyzed hyaluronic acid, Parfum, PEG-40 Hydrogenated Castor Oil, DMDM Hydantoin, Iodopropynyl Butylcarbamate, Citric Acid",
        "description": "Спрей увлажняющий с гиалуроновой кислотой Aqua Comfort Mist мгновенно восстановит увлажненность сухой, обезвоженной кожи. Входящие в состав низкомолекулярная гиалуроновая кислота, глицерин, бетаин и мочевина быстро и эффективно увлажняют кожу. При регулярном применении повышается эластичность кожи, снижается трансэпидермальная потеря воды, восстанавливается защитный барьер, улучшается внешний вид кожи, устраняется шелушение.",
        "usage": """Распылите спрей на лицо на расстоянии 15-20 см, избегая попадания в глаза.

Для ежедневного использования после очищения кожи лица.
Поверх макияжа в течение дня по мере необходимости для интенсивного увлажнения сухой кожи.
Меры предосторожности: не наносить на повреждённую кожу. Во избежание индивидуальной непереносимости компонентов перед применением протестируйте на небольшом участке кожи.""",
        "purpose": "Увлажнение, питание",
        "price": 2151,
        "volume": 150,
        "photo": "/static/shops/aravia_comfort_mist.webp",
        "brand_id": 1,
        "category_id": 3,
        "type_id": 9,
    },
    {
        "product_name": "Aravia Professional Сыворотка для лица",
        "composition": "Aqua, Niacinamide, Glycerin, Isononyl Isononanoate, Propanediol, Potassium Cetyl Phosphate, Phenoxyethanol, Polysorbate 80, Sorbitan Stearate, Dimethicone, Squalane, Ethylparaben, Panthenol, Sodium Polyacrylate, Allantoin, Methylparaben, Xanthan Gum, Propylparaben, Parfum, Saccharomyces/Zinc Ferment, Aloe Barbadensis Leaf Extract, Butylene Glycol, Leuconostoc/Radish Root Ferment Filtrate, Bioflavonoids, Brassica Oleracea Italica (Broccoli) Extract.",
        "description": """Профессиональная рецептура сыворотки на основе ниацинамида и цинка разработана для решения проблем жирной, комбинированной кожи, склонной к появлению несовершенств.
Применение средства в рамках профессиональной процедуры позволяет улучшить состояние проблемной кожи, уменьшить воспаления и предотвратить появления новых, сузить поры, нивелировать следы постакне.
Укрепляя защитные свойства эпидермиса, сыворотка усиливает местный иммунитет, снижает покраснения, обладает успокаивающим действием, повышает показатели увлажненности.""",
        "usage": "После очищения и тонизирования нанести небольшое количество сыворотки на кожу лица до полного впитывания. Нанести маску или крем по типу кожи, согласно протоколу процедуры.",
        "purpose": "Против несовершенств, увлажнение, для сужения пор, успокаивающее",
        "price": 5948,
        "volume": 100,
        "age": 15,
        "photo": "/static/shops/aravia_serum.webp",
        "brand_id": 1,
        "category_id": 3,
        "type_id": 4,
    },
    {
        "product_name": "Aravia Professional Пенка для умывания",
        "composition": "Aqua, Cocamidopropyl Betaine, Sodium Lauroyl Sarcosinate, Glycerin, Echinacea Angustifolia Extract, Trifolium Pratense Extract, Glyceryl Glucoside, Lactulose, Panthenol, Sodium Hyaluronate, Lactic Acid, 1,2-Hexanediol, Parfum.",
        "description": """Деликатно очищает кожу, оставляет приятное ощущение мягкости и комфорта.
Не нарушает гидролипидный барьер, не провоцирует появление сухости и стянутости.
Плотная кремовая пена защищает кожу от лишних трений при умывании.

Активный комплекс AR'FITO: лактулоза + экстракт эхинацеи + экстракт красного клевера + пантенол + глицерил глюкозид.
Разработан специалистами компании Aravia, направлен на активное восстановление кожи.
• Интенсивно увлажняет.
• Восстанавливает и поддерживает микробиом кожи.
• Повышает местный иммунитет.
• Стимулирует защиту кожи.

Гиалуроновая кислота:
Естественный для человеческой кожи компонент, который эффективно ухаживает за ней, доставляя все полезные вещества в глубокие слои эпидермиса.
• Оказывает активное увлажняющее действие.
• Стимулирует собственную систему увлажнения кожи.
• Улучшает её барьерную функцию.""",
        "usage": """
1. Небольшое количество пенки нанесите на влажную кожу лица.
2. Легкими массажными движениями проведите очищение.
3. Смойте водой.""",
        "purpose": "Восстановление, очищение, увлажнение",
        "price": 3969,
        "volume": 160,
        "photo": "/static/shops/aravia_care_cleanser.webp",
        "brand_id": 1,
        "category_id": 1,
        "type_id": 7,
    },
    {
        "product_name": "Aravia Professional Тонер-мист восстанавливающий с пребиотиками для лица",
        "composition": "Aqua, Glycerin, Panthenol, Aloe Barbadensis Leaf Juice, Lactulose, Phenoxyethanol, Allantoin, Hydroxyacetophenone, Caprylyl Glycol, PEG-40 Hydrogenated Castor Oil, Arginine, Parfum, Potassium Sorbate, Citric Acid, Sodium Benzoate.",
        "description": "Профессиональная формула миста создана для надежной защиты нежной кожи лица при частом ношении масок, постоянном нахождении в помещениях с сухим воздухом, и других вредных факторов окружающей среды. Предотвращает появление раздражений из-за трения в «масочных» зонах-на щеках, носу и подбородке, опрелостей вследствие высокой влажности под маской. Сбалансированная комбинация специально подобранных ингредиентов помогает предотвратить появление различных высыпаний на коже, склонной к воспалениям. Обладая увлажняющим, успокаивающим и противовоспалительным свойствами, мист обеспечивает эффективную защиту и восстановление кожи в течение всего дня. Удобен в применении, быстро впитывается, не оставляет липкости.",
        "usage": "Распылить мист на лицо, держа флакон на расстоянии 20-30 см, дать полностью впитаться. Не смывать. Применять по мере необходимости в течение дня. Возможно использование поверх макияжа.",
        "purpose": "Против несовершенств, увлажнение, снятие раздражения",
        "price": 2860,
        "volume": 110,
        "photo": "/static/shops/aravia_mist_prebiotic.webp",
        "brand_id": 1,
        "category_id": 2,
        "type_id": 29,
    },
    {
        "product_name": "Aravia Professional Мист экспресс-увлажнение с мочевиной 10%",
        "composition": "Aqua, Hydroxyethyl Urea, Glycerin, Aloe Barbadensis Leaf Juice, Panthenol, Allantoin, Glucose, Sorbitol, Arginine, Sodium Glutamate, Urea, Sodium Hyaluronate, Glycine, Hydrolyzed Wheat Protein, Lactic Acid, Sodium PCA, Caprylyl Glycol, Hydroxyacetophenone, PEG-40 Hydrogenated Castor Oil, Potassium Sorbate, Citric Acid, Sodium Benzoate, Parfume, Phenoxyethanol",
        "description": "Мист для лица с эффектом ультраувлажнения поможет быстро и эффективно вернуть коже чувство комфорта после умывания и в течение дня. Мелкодисперсное облако из влаги освежает и тонизирует кожу, мгновенно устраняя чувство стягивания. Главный увлажняющий компонент – мочевина в концентрации 10% – обладает способностью связывать молекулы воды и удерживать ее в роговом слое, сохраняя увлажненность кожи на длительное время. Растительный аналог натурального увлажняющего фактора и Д-пантенол усиливают действие мочевины, способствуют повышению эластичности кожи и возвращают ей естественный влагоудерживающий потенциал. Благодаря повышению уровня влаги в коже замедляются процессы старения и разглаживаются мелкие морщинки. Мист не оставляет липкой пленки, быстро впитывается и оставляет приятные ощущения на коже.",
        "usage": "Распылить мист на лицо с расстояния 15-20 см, избегая попадания в глаза. Оставить до полного впитывания.",
        "purpose": "Увлажнение, питание, тонизирование",
        "price": 2762,
        "volume": 150,
        "photo": "/static/shops/aravia_moisure_mist.webp",
        "brand_id": 1,
        "category_id": 3,
        "type_id": 9,
    },
    {
        "product_name": "Aravia Professional Омолаживающая сыворотка для лица",
        "composition": "Aqua, Lactic Acid, Arginine, Glycerin, Phenoxyethanol, Hydroxyethylcellulose, PEG-40 Hydrogenated Castor Oil, Ethylhexylglycerin, Parfum, Soluble Collagen, Dimethyl MEA, Butylene Glycol, Caprylyl Glycol, Pentylene Glycol, Hydroxyacetophenone.",
        "description": """Активная формула сыворотки на основе молочной кислоты, морского коллагена, ДМАЭ и аргинина запускает процесс комплексного омоложения кожи, усиливает эффект интенсивного и ежедневного ухода за зрелой кожей и кожей с первыми признаками старения.
Молочная кислота - усиливает синтез коллагена и эластина, запускает процесс регенерации, увлажняет, выравнивает рельеф.
Морской коллаген-стимулирует фибробласты к синтезу новых коллагеновых волокон, предотвращает образование морщин и способствует разглаживанию существующих.
ДМАЭ-работает как оксидант, запускающий процесс комплексного омоложения кожи, регулирует мышечный тонус, обеспечивает глубокое увлажнение и эффект лифтинга.
Аргинин- стимулирует синтез коллагена и эластина, повышает тургор, укрепляют кожный каркас, заметно улучшают цвет лица.""",
        "usage": "После очищения и тонизирования нанести небольшое количество сыворотки на кожу лица до полного впитывания. Нанести крем по типу кожу.",
        "purpose": "Против признаков старения, увлажнение, лифтинг",
        "price": 2379,
        "volume": 50,
        "age": 40,
        "photo": "/static/shops/aravia_dmae.webp",
        "brand_id": 1,
        "category_id": 3,
        "type_id": 4,
    },
    {
        "product_name": "Aravia Professional Пептидный крем для лица",
        "composition": "Aqua, Glyceryl Stearate, Simmondsia Chinensis (Jojoba) Seed Oil, Crambe Abyssinica Seed Oil, Glycerin, Echinacea Angustifolia Extract, Trifolium Pratense Extract, Niacinamide, Cetearyl Alcohol, Potassium Cetyl Phosphate, Isononyl Isononanoate, Caprylic/Capric Triglyceride, Dimethicone, Lactulose, Glyceryl Glucoside, Panthenol, Lactic Acid, Palmitoyl Tripeptide-1, Palmitoyl Tetrapeptide-7, Laminaria Digitata Extract, Hydrogenated Lecithin, Ceramide EOP, Ceramide NS, Ceramide NP, Ceramide AS, Ceramide AP, Cholesterol, 1,2-Hexanediol, Acrylates/ C10-30 Alkyl Acrylate Crosspolymer, Sodium Polyacrylate, Tocopheryl Acetate, Triethanolamine, Parfum.",
        "description": """Успокаивающий крем с насыщенной текстурой для интенсивного ухода.
Мгновенно реанимирует кожу, снимает чувство стянутости и дискомфорта.

Активный комплекс AR'FITO: лактулоза + экстракт эхинацеи + экстракт красного клевера + пантенол + глицерил глюкозид.
Разработан специалистами компании Aravia, направлен на активное восстановление кожи.
• Интенсивно увлажняет.
• Восстанавливает и поддерживает микробиом кожи.
• Повышает местный иммунитет.
• Стимулирует защиту кожи.

Сочетание специально подобранных пептидов стимулирует синтез коллагена, эластина и ламинина, которые формируют внеклеточный матрикс.

Пальмитоил трипептид-1: низкомолекулярный пептид, заживляет повреждения, разглаживает текстуру кожи.
Пальмитоил тетрапептид-7: снимает воспаления и играет важную роль в замедлении старения кожи.
Церамиды: являются строительными элементами кожи, образуют защитный слой. Снимают шелушения и улучшают способность кожи удерживать влагу.""",
        "usage": "Небольшое количество крема нанести на чистую кожу до полного впитывания. Применять утром и/или вечером в качестве основного ухода.",
        "purpose": "Восстановление, увлажнение, выравнивание тона, разглаживание, успокаивающее",
        "price": 5890,
        "volume": 50,
        "photo": "/static/shops/aravia_care_balm.webp",
        "brand_id": 1,
        "category_id": 3,
        "type_id": 1,
    },
    {
        "product_name": "Aravia Professional Маска-мусс для лица",
        "composition": "Aqua, Butyrospermum Parkii (Shea) Butter, Caprylic/Capric Triglyceride, Sorbitol, Potassium Cetyl Phosphate, Cetearyl Alcohol, Glyceryl Stearate, Cetearyl Glucoside, Chinensis (Jojoba) Seed Oil, Tapioca Starch, Glycerin, Echinacea Angustifolia Extract, Trifolium Pratense Extract, Lactulose, Glyceryl Glucoside, Panthenol, Lactic Acid, 1,2-Hexanediol, Palmitoyl Tripeptide-1, Palmitoyl Tetrapeptide-7, Laminaria Digitata Extract, Hydrogenated Lecithin, Ceramide EOP, Ceramide NS, Ceramide NP, Ceramide AS, Ceramide AP, Cholesterol, Sodium Hyaluronate, Tocopheryl Acetate, Methylpropanediol, Caprylyl Glycol, Polyquaternium-80, Didecyldimonium Chloride, Parfum.",
        "description": """Моментально снимает раздражение и покраснения, восстанавливает гидролипидный барьер.
Маска имеет приятную слегка взбитую текстуру мусса, за счёт чего пользоваться ею вдвойне комфортно и приятно.

Активный комплекс AR'FITO: лактулоза + экстракт эхинацеи + экстракт красного клевера + пантенол + глицерил глюкозид.
Разработан специалистами компании Aravia, направлен на активное восстановление кожи.
• Интенсивно увлажняет.
• Восстанавливает и поддерживает микробиом кожи.
• Повышает местный иммунитет.
• Стимулирует защиту кожи.

Сочетание специально подобранных пептидов стимулирует синтез коллагена, эластина и ламинина, которые формируют внеклеточный матрикс.

Пальмитоил трипептид-1: низкомолекулярный пептид, заживляет повреждения, разглаживает текстуру кожи.
Пальмитоил тетрапептид-7: снимает воспаления и играет важную роль в замедлении старения кожи.""",
        "usage": "Нанесите небольшое количество маски на чистую кожу лица, лёгкими массирующими движениями, избегая области вокруг глаз, через 10-15 минут смойте тёплой водой.",
        "purpose": "Восстановление, увлажнение, разглаживание, снятие раздражения, успокаивающее",
        "price": 3300,
        "volume": 100,
        "photo": "/static/shops/aravia_muss.webp",
        "brand_id": 1,
        "category_id": 8,
        "type_id": 13,
    },
    {
        "product_name": "Aravia Professional Липосомальный крем для кожи вокруг глаз",
        "composition": "Aqua, Glycerin, Caprylic/Capric Triglyceride, Isononyl Isononanoate, Sodium Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Dimethicone, Trideceth-6, PEG/PPG-18/18 Dimethicone, Glycyrrhiza Glabra Root Extract, Populus Tremuloides Bark Extract, Glyceryl Glucoside, Squalane, Phospholipids, Retinol, Troxerutin, Panthenol, 1,2-Hexanediol, Sodium Hyaluronate, Parfum, Tetramethyl Acetyloctahydronaphthalenes, Hexamethylindanopyran, Alpha-Isomethyl Ionone, Juniperus Virginiana Oil, Linalyl Acetate, Citronellol, Linalool.",
        "description": """Крем стимулирует обновление клеток, уменьшая морщины, темные круги и отечность, делает кожу более гладкой и подтянутой.

Липосомальный ретинол.
Уникальная форма ретинола, заключенная в фосфолипидные липосомы для глубокого проникновения в кожу, обеспечивая эффективное воздействие на дерму без раздражения.

Комплекс arageless®
Разработан специалистами компании aravia, активно увлажняет, регенерирует и защищает кожу, способствует сохранению молодости клеток.""",
        "usage": """
1. Нанести небольшое количество крема на кожу вокруг глаз. Легкими похлопывающими движениями вбить крем до полного впитывания.
2. Использовать крем вечером, начиная с 2-3 раз в неделю, постепенно увеличивая частоту применения.
3. В первый месяц рекомендуется использовать крем через день, затем ежедневно.""",
        "purpose": "Против признаков старения, увлажнение, лифтинг, от отечности, от темных кругов",
        "price": 6013,
        "volume": 30,
        "photo": "/static/shops/aravia_retinol.webp",
        "brand_id": 1,
        "category_id": 6,
        "type_id": 1,
    },
    {
        "product_name": "Aravia Professional СС-крем SPF20",
        "composition": "Aqua, Ethylhexyl Methoxycinnamate, C12-15 Alkyl Bensoate, Potassium Cetyl Phosphate, Glycerin, Butyl Methoxydibenzoylmethane (Avobenzone), Butyrospermum Parkii (Shea Butter), Dimethicone, Cyclopentasiloxane, CI 77492, CI 77891, CI 77491, CI 77499, Ammonium Acryloyldimethyltaurate/VP Copolymer, ВНТ, Phenoxyethanol (and) Methylparaben (and) Ethylparaben (and) Propylparaben, Parfum",
        "description": "Защитный СС-крем с тонирующим эффектом для всех типов кожи. Создаёт на коже дышащий барьер от бактерий, ультрафиолета и других негативных факторов окружающей среды. Натуральный оттенок крема идеально подходит для слегка загорелой кожи. Благодаря легкой текстуре крем подстраивается под естественный цвет лица, создавая здоровое сияние. Некомедогенно.",
        "usage": "Встряхнуть перед применением, нанести небольшое количество крема на кожу, распределить тонкой вуалью по коже при помощи кисти для макияжа, спонжа или подушечек пальцев. При необходимости нанести второй слой.",
        "purpose": "spf 20+",
        "price": 3608,
        "volume": 50,
        "photo": "/static/shops/aravia_cc.webp",
        "brand_id": 1,
        "category_id": 5,
        "type_id": 1,
    },
    {
        "product_name": "Aravia Professional Липосомальный тонер для лица",
        "composition": "Aqua, Isopentyldiol, Caprylic/Capric Triglyceride, Oenothera Biennis (Evening Primrose) Oil, Aloe Barbadensis Leaf Juice, Sodium Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Dimethicone, Trideceth-6, PEG/PPG-18/18 Dimethicone, Glycerin, Glycyrrhiza Glabra Root Extract, Populus Tremuloides Bark Extract, Glyceryl Glucoside, Phospholipids, Retinol, Panthenol, Pullulan, Sodium Hyaloronate, 1,2-Hexanediol, Parfum, Tetramethyl Acetyloctahydronaphthalenes, Hexamethylindanopyran, Alpha-Isomethyl Ionone, Juniperus Virginiana Oil, Linalyl Acetate, Citronellol, Linalool.",
        "description": """Тонер стимулирует клеточное обновление, уменьшает видимость морщин, замедляет процесс возрастных изменений. Идеально подходит для ежедневного применения и адаптации кожи к ретиноловому уходу.

Липосомальный ретинол.
Уникальная форма ретинола, заключенная в фосфолипидные липосомы для глубокого проникновения в кожу без раздражения.

Комплекс arageless®
Разработан специалистами компании aravia, активно увлажняет, регенерирует и защищает кожу, способствует сохранению молодости клеток.""",
        "usage": "Нанести тонер на очищенную кожу лица, шеи и зоны декольте с помощью ватного диска, дать впитаться. Использовать только в вечернем уходе.",
        "purpose": "Восстановление, против признаков старения, увлажнение, лифтинг",
        "price": 6930,
        "volume": 150,
        "age": 35,
        "photo": "/static/shops/aravia_retinol_toner.webp",
        "brand_id": 1,
        "category_id": 2,
        "type_id": 29,
    },
    {
        "product_name": "Aravia Professional Энзимная пудра для умывания",
        "composition": "Disodium Lauryl Sulfosuccinate, Papain, Kaolin, Starch, Maltodextrin, Calcium Carbonate, Xanthan Gum, Talc, Parfum.",
        "description": """Воздушная мелкодисперсная пудра.
При соединении с водой взбивается в мягкую пену, которая глубоко очищает поры от загрязнений, удаляет остатки макияжа.
Благодаря энзимам папайи, полученным из млечного сока, нежно отшелушивает ороговевшие клетки эпидермиса.
Устраняет пастозность, обеспечивает ровный гладкий фарфоровый цвет кожи.
Мягко воздействуя на кожу, предохраняет её от пересушивания, оставляет ощущение гладкости и шелковистости.""",
        "usage": """
1. Небольшое количество пудры насыпать в мокрую ладонь.
2. Вспенить средство и массажными движениями нанесите на влажную кожу.
3. Смыть водой.""",
        "purpose": "Очищение, отшелушивание",
        "price": 4511,
        "volume": 150,
        "photo": "/static/shops/aravia_enzyme.webp",
        "brand_id": 1,
        "category_id": 1,
        "type_id": 10,
    },
    {
        "product_name": "Aravia Professional Гель-пилинг для лица",
        "composition": "Propylene Glycol, Aqua, Mandelic Acid, Hydroxyethylcellulose, Phenoxyethanol, Ethylhexylglycerin.",
        "description": """Всесезонный профессиональный пилинг на основе миндальной кислоты разработан для очищения и обновления чувствительной, реактивной кожи с признаками купероза, в том числе для кожи с первыми признаками старения. Миндальная (фенилгликолевая) кислота имеет большой молекулярный вес, благодаря чему пилинг атравматично и комфортно воздействует на поверхность эпидермиса, удаляет омертвевшие чешуйки и улучшает клеточное дыхание. Пилинг оказывает увлажняющее, стимулирующее, антиоксидантное и противомикробное действия. Миндальная кислота в составе средства стимулирует синтез коллагена, активизирует клеточное обновление, обуславливает щадящее действие на кожу, не обладает фотосенсибилизирующем действием и не влияет на принудительную выработку меланина, поэтому пилинг проводится в весенне-летний период, и относится к всесезонным поверхностным процедурам.

Особенности: Для чувствительной кожи. pH 2,0. Концентрация кислот 15 %.

Миндальная кислота-относится к фруктовым кислотам (АНА – альфа-гидрокси кислота). Природный источник – миндаль. Удаляет ороговевшие чешуйки и мертвые клетки, обеззараживает поверхность и эффективно борется с угрями, комедонами, мелкими шрамами, запуская естественные процессы регенерации. Обеспечивает мягкое воздействие и подходит для нежной чувствительной кожи с признаками купероза.

Показания к применению:

-тусклый цвет лица -себорея -постакне -себорейный кератоз -нарушение микрорельефа кожи -гиперпигментация -расширенные поры в Т-зоне -низкий тонус кожи -первые признаки старения кожи

Противопоказания к применению: -купероз 3 стадия -индивидуальная непереносимость или повышенная чувствительность к компонентам препарата -нарушение целостности кожного покрова -дерматиты, дерматозы или иные кожные заболевания в стадии обострения -инфекционные заболевания в стадии обострения -посещение солярия""",
        "usage": """Нанесите гель тонкой кисточкой на чистую сухую кожу. Начинайте с менее чувствительных участков Т-зоны. Не проводите кисточкой более одного раза по одному и тому же участку кожи. С осторожностью наносите на зоны с куперозом. Оставьте на 1-10 минут в зависимости от целей процедуры и чувствительности кожи пациента. По завершение экспозиции нанесите гель-нейтрализатор. Тщательно смойте состав с кожи чистой прохладной водой и мягкими салфетками. При необходимости нанесите гель-нейтрализатор повторно.

Внимание! Ознакомьтесь с инструкцией перед применением.

Меры предосторожности

Не наносите пилинг на раздражённую и повреждённую кожу. Перед первым применением протестируйте пилинг на небольшом участке кожи, чтобы исключить индивидуальную непереносимость компонентов. Не наслаивайте пилинг и не используйте под целлофановую плёнку. Избегайте попадания в глаза. При попадании в глаза сразу же промойте их большим количеством прохладной проточной воды и слабым раствором соды. Особенности химических пилингов с кислотами Во время экспозиции пилинга допустима небольшая локальная эритема (покраснение) и лёгкое пощипывание, покалывание кожи. При сильной эритеме, жжении или побелении участков кожи, похожем на иней (фрост-эффекте) быстро нанесите нейтрализатор локально на проблемные участки. Если вы делаете пилинг дома самостоятельно, нанесите пилинг локально, затем на всё лицо, выдержите время, указанное в инструкции и тщательно смойте пилинг и нейтрализатор большим количеством прохладной проточной воды. Не используйте горячую воду, она усилит жжение и дискомфорт.

После процедуры возможно небольшое локальное шелушение и лёгкая эритема в течении нескольких часов. Если эритема усиливается или сохраняется дольше 6 часов, появился зуд, жжение, усилился дискомфорт, обязательно проконсультируйтесь с косметологом. Для купирования шелушения используйте назначенный вашим косметологом домашний уход.""",
        "purpose": "Восстановление, против признаков старения",
        "price": 4907,
        "volume": 100,
        "age": 35,
        "photo": "/static/shops/aravia_renewal.webp",
        "brand_id": 1,
        "category_id": 8,
        "type_id": 33,
    },
    {
        "product_name": "Aravia Professional Гель-контур для век увлажняющий",
        "composition": "Hydroxyethyl Urea, Hyaluronic acid, Troxerutin",
        "description": "Гель легкой текстуры для контура вокруг глаз с интенсивно увлажняющим действием. Освежает и тонизирует нежную кожу век, наполняет энергией, устраняет следы усталости.",
        "usage": "Нанести небольшое количество геля на кожу вокруг глаз. Легкими похлопывающими движениями вбить гель до полного впитывания.",
        "purpose": "Увлажнение",
        "price": 6133,
        "volume": 30,
        "photo": "/static/shops/aravia_eye_gel.webp",
        "brand_id": 1,
        "category_id": 6,
        "type_id": 2,
    },
]

_SHOP_3_PRODUCTS = [
    {
        "product_name": "ELEMIS Крем для умывания",
        "composition": "Aqua/Water/Eau, Sodium Lauroyl Sarcosinate, Glycerin, Cocamidopropyl Betaine, Acrylates Copolymer, Polysorbate 20, Coco-¬Glucoside, Glycol Distearate, Glyceryl Oleate, Sodium Lactate, Dicaprylyl Ether, Phenoxyethanol, Lauryl Alcohol, Fragrance (Parfum), Sodium Chloride, Orbignya Oleifera (Babassu) Seed Oil, Xanthan Gum, Caprylyl Glycol, Propylene Glycol, Sodium Hydroxide, Chlorphenesin, Citric Acid, Glyceryl Stearate, Papain, Galactoarabinan*, Disodium EDTA, Behenyl Alcohol, Butyrospermum Parkii (Shea) Butter, Benzoic Acid, Moringa Pterygosperma Seed Extract, Hydrogenated Castor Oil, Disodium Phosphate, Stearyl Alcohol, Protease, Subtilisin, Tocopheryl Acetate (Vitamin E), Tocopherol, Hydrogenated Palm Glycerides Citrate, Poria Cocos Extract.",
        "description": """Крем для умывания Дайнемик Anti-age от Elemis стимулирует естественный цикл обновления клеток, нежно отшелушивает омертвевшие клетки кожи, активно разглаживая и очищая кожу.

• Этот бестселлер для умывания глубоко очищает кожу, придавая помолодевший и свежий вид.

• Выравнивает цвет лица.

• Крем для умывания можно использовать в душе для очищения кожи “на ходу”.

В зависимости от партии может незначительно отличаться дизайн упаковки товара, на качество и свойства продукта это не влияет.""",
        "usage": "Нанесите на кожу лица, шеи и декольте массирующими движениями. Смочите кончики пальцев водой и продолжите массажные движения до появления мягкой пены. Смойте теплой водой, вытрите лицо насухо чистым полотенцем.",
        "purpose": "Очищение",
        "price": 42600,
        "volume": 200,
        "photo": "/static/shops/elemis_cream.webp",
        "brand_id": 4,
        "category_id": 1,
        "type_id": 1,
    },
    {
        "product_name": "ELEMIS Очищающий крем для проблемной кожи на основе глины",
        "composition": "Aqua/Water/Eau, Kaolin, Decyl Glucoside, Glycerin, Butylene Glycol, Montmorillonite, Fragrance (Parfum), Xanthan Gum, Hydroxyacetophenone, Phenoxyethanol, Polysorbate 20, Citric Acid, Disodium EDTA, Limonene, Benzyl Salicylate, Citrus Aurantium Amara (Bitter Orange) Peel Oil, Juniperus Virginiana Oil, Pentylene Glycol, Peumus Boldus Leaf Extract, Hexyl Cinnamal, Lactobacillus Ferment, Crataegus Oxyacantha Extract, Citrus Aurantium Bergamia (Bergamot) Fruit Oil, Citrus Nobilis (Mandarin Orange) Peel Oil, Pogostemon Cablin Oil, Citral, Citronellol, Dipteryx Odorata Seed Extract, Eugenia Caryophyllus (Clove) Bud Oil, Cananga Odorata Flower Oil, Citrus Aurantium Amara (Bitter Orange) Flower Oil, Eugenia Caryophyllus (Clove) Leaf Oil, Juniperus Mexicana Oil, Linum Usitatissimum Seed Oil.",
        "description": "Очистите поры и уменьшите появление несовершенств с помощью этого деликатного средства для умывания. Формула, специально разработанная для жирной или склонной к высыпаниям коже, содержит каолиновую глину для удаления излишков кожного себума и ежедневных загрязнений. Очищающий крем для проблемной кожи на основе глины также помогает заметно улучшить рельеф кожи, сводя к минимуму появление черных точек и следов от высыпаний. Достаточно деликатный для ежедневного использования, он приносит ощущение чистоты и свежести, которое сохраняется весь день.",
        "usage": "Использовать каждый день утром и вечером. Нанесите средство размером с горошину на кожу массирующими движениями. Смойте теплой водой, вытрите лицо насухо чистым полотенцем.",
        "purpose": "Очищение",
        "price": 37200,
        "volume": 150,
        "photo": "/static/shops/elemis_clay.webp",
        "brand_id": 4,
        "category_id": 1,
        "type_id": 1,
    },
    {
        "product_name": "ELEMIS Гель для умывания с Омега-комплексом",
        "composition": "Aqua/Water/Eau, Sodium Lauroyl Sarcosinate, Glycerin, Cocamidopropyl Betaine, Acrylates Copolymer, Polysorbate 20, Sodium Lactate, Coco-Glucoside, Glyceryl Oleate, Dicaprylyl Ether, Lauryl Alcohol, Sodium Chloride, Phenoxyethanol, Xanthan Gum, Persea Gratissima (Avocado) Oil, Chlorphenesin, Sodium Hydroxide, Citric Acid, Fragrance (Parfum), Alpha-Glucan Oligosaccharide, Brassica Oleracea Italica (Broccoli) Seed Oil, Cucurbita Pepo (Pumpkin) Seed Oil, Galactoarabinan, Disodium EDTA, Salvia Hispanica Seed Oil, Limonene, Citrus Aurantium Dulcis (Orange) Peel Oil, Sodium Dehydroacetate, Caramel, Amyris Balsamifera Bark Oil, Urtica Dioica (Nettle) Juice, Cymbopogon Martini Oil, Geraniol, Linalool, Rosmarinus Officinalis (Rosemary) Leaf Oil, Daucus Carota Sativa (Carrot) Seed Oil, Brassica Oleracea Acephala (Kale) Leaf Extract, Triticum Aestivum (Wheatgrass) Leaf Extract, Magnesium Aspartate, Zinc Gluconate, Maltodextrin, Polyglyceryl-3 Diisostearate, Chlorophyllin-C opper Complex, Hydrogenated Palm Glycerides Citrate, Tocopherol, Copper Gluconate, Sodium Benzoate, Potassium Sorbate, Ascorbic Acid.",
        "description": "Этот питательный гель для умывания с Омега-комплексом Superfood от Elemis оживляет и освежает кожу, мягко очищая ее. Деликатная формула средства не нарушает натуральный кожный барьер кожи. Липиды суперфудов, масло семян брокколи, авокадо и тыквенного семени в сочетании с активным пребиотиком, полученным из фруктозы, помогают поддерживать здоровый баланс микрофлоры кожи. Гель для умывания с Омега-комплексом Superfood от Элемис обогащен питательными веществами зеленых суперфудов. Авокадо славится своими питательными свойствами благодаря своему уровню содержания омега-9. Он содержит более 25 питательных веществ, жизненно важных для здоровья кожи, включая витамины, минералы и каротиноиды. Корень моркови богат каротинами и витаминами С и А, которые помогают коже смягчаться и укрепляться. Эфирное масло розмарина с антиоксидантами стимулирует клетки кожи, бодрит, тонизирует и восстанавливает. Богатое антиоксидантами и незаменимыми жирными кислотами масло семян брокколи помогает сформировать защитный слой на коже, герметизируя влагу, сохраняя кожу увлажненной. Благодаря витамину C он питает и смягчает кожу, делая ее здоровой и сияющей. Экстракт крапивы содержит витамины А, В, С, D и К. Он содержит большое количество белков и аминокислот. Крапива действует как мягкое вяжущее средство и обладает противовоспалительными свойствами",
        "usage": "Используйте утром и вечером. Разотрите Гель для умывания с Омега-комплексом СуперФуд от Elemis между ладоней с водой и аккуратно промассируйте лицо. Смойте водой и промокните сухим полотенцем. При попадании в глаза тщательно промойте водой.",
        "purpose": "Очищение",
        "price": 22344,
        "volume": 200,
        "photo": "/static/shops/elemis_wash.webp",
        "brand_id": 4,
        "category_id": 1,
        "type_id": 2,
    },
    {
        "product_name": "ELEMIS Мист для лица 4 в 1",
        "composition": "Aqua/Water/Eau, Glycerin, Aloe Barbadensis Leaf Juice, Phenoxyethanol, Polysorbate 20, Methyl Gluceth-20, Disodium EDTA, Chlorphenesin, Saponins, Cocos Nucifera (Coconut) Water, Alpha-Glucan Oligosaccharide, Sodium Dehydroacetate, Fragrance (Parfum), Limonene, Citrus Aurantium Dulcis (Orange) Peel Oil, Amyris Balsamifera Bark Oil, Cymbopogon Martini Oil, Geraniol, Linalool, Rosmarinus Officinalis (Rosemary) Leaf Oil, Aspalathus Linearis (Rooibos) Leaf Extract, Butylene Glycol, Daucus Carota Sativa (Carrot) Seed Oil, Sodium Hydroxide, Leuconostoc/Radish Root Ferment Filtrate, 1,2-Hexanediol, Lactobacillus/Soybean (Kefir) Ferment Extract, Citric Acid, Sodium Benzoate, Potassium Sorbate.",
        "description": "Порадуйте свою кожу увлажнением с Мистом для лица 4 в 1 Кефир-Чай Суперфуд от ELEMIS, обогащенным антиоксидантами Суперфудов. Увлажненная и свежая кожа в течение всего дня. Многофункциональный мист тонизирует, насыщает кожу влагой и успокаивает. Идеально подходит для фиксации макияжа, благодаря чему Ваш макияж выглядит свежим весь день.",
        "usage": "Закройте глаза и распылите непосредственно на лицо. Используйте утром и вечером как тоник, основу под макияж, фиксирующее средство, а также в течение дня как увлажняющий спрей.",
        "purpose": "Увлажнение, питание",
        "price": 23520,
        "volume": 100,
        "photo": "/static/shops/elemis_mist.webp",
        "brand_id": 4,
        "category_id": 2,
        "type_id": 9,
    },
    {
        "product_name": "ELEMIS Питательный ночной крем для лица 2 в 1",
        "composition": "Aqua/Water/Eau, PEG-8, Glycerin, Caprylic/Capric Triglyceride, Prunus Amygdalus Dulcis (Sweet Almond) Oil, Dicaprylyl Carbonate, Sodium Polyacrylate, Butyrospermum Parkii (Shea) Butter, Hydroxyacetophenone, Phenoxyethanol, Theobroma Cacao (Cocoa) Seed Butter, Fragrance (Parfum), Carbomer, Disodium EDTA, Alpha-Glucan Oligosaccharide, Bentonite, Chondrus Crispus (Carrageenan) Extract, Passiflora Edulis Seed Oil, Limonene, Citrus Aurantium Dulcis (Orange) Peel Oil, Propanediol, Glyceryl Acrylate/Acrylic Acid Copolymer, Linalool, Benzyl Alcohol, Citronellol, Lithothamnion Calcareum Extract, Sodium Hydroxide, Theobroma Cacao (Cocoa) Seed Extract, Litsea Cubeba Fruit Oil, Citrus Aurantifolia (Lime) Oil, Musa Sapientum (Banana) Flower Extract, Citral, Myrciaria Dubia Fruit Extract, Tocopherol, Dehydroacetic Acid, Sodium Benzoate, Citric Acid, Potassium Sorbate.",
        "description": """Кожа вашей мечты сразу после пробуждения – «сон красоты» стал возможен благодаря роскошному Питательному ночному крему для лица 2 в 1 Суперфуд! Идеально подходящий для всех типов кожи, этот балансирующий гель-крем с пребиотиками словно окутывает вашу кожу нежнейшей вуалью и работает всю ночь, обеспечивая необходимое увлажнение и заботу.
Деликатная формула содержит Экстракт Каму-Каму, известный источник витамина С, и масло Какао, содержащее омега-6 и -9 жирные кислоты, которые отлично увлажняют и поддерживают здоровье кожи. Ночной крем обогащен клетчаткой, витаминами и минералами, а также содержит Экстракт Цветов Банана, обладающий увлажняющими свойствами и насыщающий кожу пребиотиками. Легчайшая шелковистая текстура – настоящее угощение для вашей кожи!
Питательный ночной крем для лица 2 в 1 Суперфуд сводит к минимуму видимые признаки усталости и помогает улучшить внешний вид кожи. Цвет лица становится сияющим, а кожа – увлажненной, гладкой и нежной!""",
        "usage": "Используйте каждый вечер или минимум два раза в неделю. Разогрейте небольшое количество крема (размером с горошину) в ладонях и разглаживающими движениями нанесите на кожу лица. При попадании в глаза тщательно промойте водой.",
        "purpose": "Увлажнение, питание",
        "price": 31416,
        "volume": 50,
        "photo": "/static/shops/elemis_superfood.webp",
        "brand_id": 4,
        "category_id": 4,
        "type_id": 1,
    },
]

SHOPS: dict[str, list[dict]] = {
    "shop_1": _SHOP_1_PRODUCTS,
    "shop_2": _SHOP_2_PRODUCTS,
    "shop_3": _SHOP_3_PRODUCTS,
}

# Maps product_name → suitable skin type IDs for cosmetic_skin_association.
# Skin IDs: 1=Normal, 2=Dry, 3=Oily, 4=Combination, 5=Sensitive, 6=Dehydrated, 7=Problematic, 8=Mature
PRODUCT_SKIN_TYPES: dict[str, list[int]] = {
    # SHOP 1 — Bioderma, Christina, OKOLO
    "Bioderma Sensibio Гель для умывания": [2, 5, 6],
    "Постпилинговый защитный крем": [1, 2, 5],
    "Ночной восстанавливающий крем для лица": [2, 6, 8],
    "Christina Muse очищающее молочко с экстрактом розы": [1, 2, 5],
    "OKOLO Пробуждающий крем для глаз": [1, 2, 5, 6],
    "OKOLO Обновляющий пилинг с тремя видами эксфолиантов": [3, 4, 7],
    "Bioderma Крем универсальный для лица и тела": [2, 5, 6],
    "Bioderma Sebium Гель для умывания": [3, 4, 7],
    "Bioderma Photoderm Крем против пигментации и морщин SPF50+": [1, 2, 4, 5, 8],
    # SHOP 2 — Aravia Professional
    "Aravia Professional Мультифункциональный тоник для лица": [1, 4, 5],
    "Aravia Professional Спрей увлажняющий с гиалуроновой кислотой": [2, 6],
    "Aravia Professional Сыворотка для лица": [3, 4, 7],
    "Aravia Professional Пенка для умывания": [1, 2, 5, 6],
    "Aravia Professional Тонер-мист восстанавливающий с пребиотиками для лица": [5, 7],
    "Aravia Professional Мист экспресс-увлажнение с мочевиной 10%": [2, 6],
    "Aravia Professional Омолаживающая сыворотка для лица": [6, 8],
    "Aravia Professional Пептидный крем для лица": [1, 2, 5],
    "Aravia Professional Маска-мусс для лица": [2, 5, 6],
    "Aravia Professional Липосомальный крем для кожи вокруг глаз": [2, 4, 8],
    "Aravia Professional СС-крем SPF20": [1, 2, 3, 4],
    "Aravia Professional Липосомальный тонер для лица": [2, 4, 8],
    "Aravia Professional Энзимная пудра для умывания": [1, 3, 4],
    "Aravia Professional Гель-пилинг для лица": [2, 5, 8],
    "Aravia Professional Гель-контур для век увлажняющий": [1, 2, 5, 6],
    # SHOP 3 — ELEMIS
    "ELEMIS Крем для умывания": [1, 2, 4, 8],
    "ELEMIS Очищающий крем для проблемной кожи на основе глины": [3, 4, 7],
    "ELEMIS Гель для умывания с Омега-комплексом": [1, 2, 4],
    "ELEMIS Мист для лица 4 в 1": [1, 2, 3, 4, 5],
    "ELEMIS Питательный ночной крем для лица 2 в 1": [1, 2, 4, 6],
}
