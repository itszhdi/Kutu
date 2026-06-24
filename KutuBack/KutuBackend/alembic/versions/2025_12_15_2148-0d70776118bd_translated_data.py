"""translated data

Revision ID: 0d70776118bd
Revises: 3c59c9150c89
Create Date: 2025-12-15 21:48:01.181759

"""

from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa
from sqlalchemy.sql import table, column
from sqlalchemy import String, Integer, Text

# revision identifiers, used by Alembic.
revision: str = "0d70776118bd"
down_revision: Union[str, None] = "3c59c9150c89"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:

    skin_types = table(
        "skin_types",
        column("skin_id", Integer),
        column("skin_name", String),
        column("skin_name_en", String),
        column("skin_name_kk", String),
    )

    categories = table(
        "categories",
        column("category_id", Integer),
        column("category_name", String),
        column("description", Text),
        column("category_name_en", String),
        column("category_name_kk", String),
        column("description_en", Text),
        column("description_kk", Text),
    )

    types = table(
        "types",
        column("type_id", Integer),
        column("type_name", String),
        column("type_name_en", String),
        column("type_name_kk", String),
    )

    cosmetics = table(
        "cosmetics",
        column("cosmetic_id", Integer),
        column("product_name", String),
        column("composition", Text),
        column("description", Text),
        column("usage", Text),
        column("purpose", String),
        column("product_name_en", String),
        column("product_name_kk", String),
        column("composition_en", Text),
        column("composition_kk", Text),
        column("description_en", Text),
        column("description_kk", Text),
        column("usage_en", Text),
        column("usage_kk", Text),
        column("purpose_en", String),
        column("purpose_kk", String),
    )

    # --------------------------------------------------------------------------
    # 2. Update Skin Types
    # --------------------------------------------------------------------------
    skin_data = [
        {"id": 1, "en": "Normal", "kk": "Qalypty"},
        {"id": 2, "en": "Dry", "kk": "Qurǵaq"},
        {"id": 3, "en": "Oily", "kk": "Maıly"},
        {"id": 4, "en": "Combination", "kk": "Aralas"},
        {"id": 5, "en": "Sensitive", "kk": "Sezimtal"},
        {"id": 6, "en": "Dehydrated", "kk": "Susyzdanǵan"},
        {"id": 7, "en": "Problematic", "kk": "Problemalı"},
        {"id": 8, "en": "Mature", "kk": "Eseıgen"},
    ]

    for item in skin_data:
        op.execute(
            skin_types.update()
            .where(skin_types.c.skin_id == item["id"])
            .values(skin_name_en=item["en"], skin_name_kk=item["kk"])
        )

    # --------------------------------------------------------------------------
    # 3. Update Categories
    # --------------------------------------------------------------------------
    cat_data = [
        {
            "id": 1,
            "en": "Cleansing",
            "kk": "Tazartý",
            "desc_en": "Includes removing impurities, excess sebum, and makeup from the skin surface.",
            "desc_kk": "Teri betinen lastanýdy, artyq maıdy jáne makııajdy ketirýdi qamtıdy.",
        },
        {
            "id": 2,
            "en": "Toning",
            "kk": "Tonızırleý",
            "desc_en": "Used after cleansing to restore the skin's pH balance and prepare it for further care.",
            "desc_kk": "Teriniń pH tepe-teńdigin qalpyna keltirý jáne ony odan ári kútimge daıyndaý úshin tazartýdan keıin qoldanylady.",
        },
        {
            "id": 3,
            "en": "Moisturizing",
            "kk": "Ylǵaldandyrý",
            "desc_en": "Saturates the skin with moisture, prevents dehydration and supports the barrier function.",
            "desc_kk": "Terini ylǵalmen qanyqtyrady, sýsyzdanýdyń aldyn alady jáne qorǵanys qyzmetin qoldaıdy.",
        },
        {
            "id": 4,
            "en": "Nourishing",
            "kk": "Qorektendirý",
            "desc_en": "Products containing concentrated active ingredients like vitamins and antioxidants for deep restoration.",
            "desc_kk": "Tereń qalpyna keltirý úshin dárýmender men antıoksıdantar sııaqty kontsentratsııalanǵan belsendi komponentteri bar quraldar.",
        },
        {
            "id": 5,
            "en": "Sun Protection (SPF)",
            "kk": "Kúnnen qorǵaý (SPF)",
            "desc_en": "Prevents harmful UV effects, burns, and photoaging.",
            "desc_kk": "Ýltrakúlgın sáýlelerdiń zııandy áserinen, kúıikterden jáne fotoqartaıýdan saqtaıdy.",
        },
        {
            "id": 6,
            "en": "Eye Care",
            "kk": "Kóz kútimi",
            "desc_en": "Special care for the thin and sensitive skin around the eyes.",
            "desc_kk": "Kóz aınalasyndaǵy juqa jáne sezimtal terige arnalǵan arnaıy kútim.",
        },
        {
            "id": 8,
            "en": "Additional Care",
            "kk": "Qosymsha kútim",
            "desc_en": "Includes exfoliation (scrubs, peels) and masks for intensive care.",
            "desc_kk": "Qarqyndy kútimge arnalǵan eksfolıatsııa (skrabtar, pılıngter) jáne maskalardy qamtıdy.",
        },
    ]

    for item in cat_data:
        op.execute(
            categories.update()
            .where(categories.c.category_id == item["id"])
            .values(
                category_name_en=item["en"],
                category_name_kk=item["kk"],
                description_en=item["desc_en"],
                description_kk=item["desc_kk"],
            )
        )

    # --------------------------------------------------------------------------
    # 4. Update Product Types
    # --------------------------------------------------------------------------
    types_data = [
        (1, "Cream", "Krem"),
        (2, "Gel", "Gel"),
        (3, "Lotion", "Loson"),
        (4, "Serum", "Sarysý"),
        (5, "Essence", "Essentsııa"),
        (6, "Oil", "Maı"),
        (7, "Foam", "Kóbik"),
        (8, "Mousse", "Mýss"),
        (9, "Spray", "Spreı"),
        (10, "Powder", "Pýdra"),
        (11, "Stick", "Stık"),
        (12, "Balm", "Balzam"),
        (13, "Mask", "Maska"),
        (14, "Milk", "Sút"),
        (15, "Fluid", "Flıýıd"),
        (16, "Pads", "Pádter"),
        (17, "Sherbet", "Sherbet"),
        (18, "Blush", "Ruımna"),
        (19, "Mascara", "Týsh"),
        (20, "Highlighter", "Haılaıter"),
        (21, "Concealer", "Konsıler"),
        (22, "Lipstick", "Erın dałaǵy"),
        (23, "Eyeliner", "Podvodka"),
        (24, "Eye Pencil", "Kóz qarandashy"),
        (25, "Lip Pencil", "Erın qarandashy"),
        (26, "Lip Gloss", "Erın jyltyraǵy"),
        (27, "Eyeshadow", "Qabaq boıaýy"),
        (28, "Bronzer", "Bronzer"),
        (29, "Toner", "Toner"),
        (30, "Micellar Water", "Mıtsellıarly sý"),
        (31, "Cushion", "Kýshon"),
        (32, "Eyebrow Pencil", "Qas qarandashy"),
    ]

    for t_id, t_en, t_kk in types_data:
        op.execute(
            types.update()
            .where(types.c.type_id == t_id)
            .values(type_name_en=t_en, type_name_kk=t_kk)
        )

    # --------------------------------------------------------------------------
    # 5. Update Cosmetics
    # --------------------------------------------------------------------------

    cosmetics_data = [
        {
            "id": 1,
            "name_en": "ROUND LAB Birch Juice Moisturizing Pad",
            "name_kk": "ROUND LAB Birch Juice Ylǵaldandyrǵysh Pádteri",
            "desc_en": "Face toner pads provide instant hydration and a cooling sensation, reducing sensitivity. Birch sap, rich in amino acids and minerals, nourishes the skin.",
            "desc_kk": "Betke arnalǵan toner-pádter mezgildik ylǵaldandyrýdy jáne salqyndyq sezimin syılaıdy, sezimtaldyqty tómendetedi. Amın qyshqyldary men mıneraldarǵa baı qalyńqı shyryny terini qorektendiredi.",
            "usage_en": "Wipe clean and dry face with the pad. Can be used as a mask: apply to skin for 3-5 minutes.",
            "usage_kk": "Taza jáne qurǵaq betti pádpen súrtińiz. Maska retinde qoldanýǵa bolady: terige 3-5 mınýtqa qaldyryńyz.",
            "purp_en": "Moisturizing, soothing",
            "purp_kk": "Ylǵaldandyrý, tynyshtandyrý",
        },
        {
            "id": 2,
            "name_en": "ROUND LAB Birch Juice Moisturizing Cleanser",
            "name_kk": "ROUND LAB Birch Juice Ylǵaldandyrǵysh Tazartqyshy",
            "desc_en": "The gel creates a thick foam that gently cleanses the skin of impurities, makeup residue, and excess sebum, maintaining its hydrolipidic balance.",
            "desc_kk": "Gel terini lastanýdan, makııaj qaldyqtarynan jáne artyq sebummnan jumsaq tazarta otyryp, gidrolipıdtik tepe-teńdikti saqtaıtyn qalyń kóbik túzedi.",
            "usage_en": "Spread a small amount of gel on wet palms and lather. Massage the face with foam, then rinse thoroughly with warm water.",
            "usage_kk": "Azdaǵan geldi dymqyl alaqanǵa jaǵyp, kóbiktendirińiz. Betti kóbikpen massajdańyz, sosyn jyly sýmen jaqsylap shaıyńyz.",
            "purp_en": "Moisturizing, cleansing",
            "purp_kk": "Ylǵaldandyrý, tazartý",
        },
        {
            "id": 3,
            "name_en": "ROUND LAB Soybean Serum",
            "name_kk": "ROUND LAB Soybean Sarysýy",
            "desc_en": "Facial serum deeply moisturizes and restores dry skin, giving it a glow. Black soybean extract and ceramides strengthen the protective barrier.",
            "desc_kk": "Bet sarysýy qurǵaq terini tereń ylǵaldandyrady jáne qalpyna keltiredi, oǵan jarqyraý beredi. Qara soıa syǵyndysy men keramıdter qorǵanys kedergisin nyǵaıtady.",
            "usage_en": "After cleansing and toning, apply the serum to the skin with light patting movements.",
            "usage_kk": "Tazartý men tonerden keıin sarysýdy terige jeńil qaqqylaý qozǵalysymen jaǵyńyz.",
            "purp_en": "Moisturizing, restoring",
            "purp_kk": "Ylǵaldandyrý, qalpyna keltirý",
        },
        {
            "id": 4,
            "name_en": "ARAVIA PROFESSIONAL Anti-Acne Gel Cleanser",
            "name_kk": "ARAVIA PROFESSIONAL Anti-Acne Gel Tazartqyshy",
            "desc_en": "Professional cleansing gel formula designed for deep and gentle removal of impurities for oily and problem skin prone to acne.",
            "desc_kk": "Aknemen kúreske beıim maıly jáne problemaly terini tereń ári jumsaq tazartýǵa arnalǵan kásibı gel formulas.",
            "usage_en": "Apply a small amount to wet skin of the face, neck, and décolleté. Cleanse with light massage movements. Rinse with water.",
            "usage_kk": "Geldiń az mólsherin bet, moıyn jáne dekolte aımaǵynyń dymqyl terisine jaǵyńyz. Jeńil massaj qozǵalysymen tazartańyz. Sýmen shaıyńyz.",
            "purp_en": "Cleansing, matting",
            "purp_kk": "Tazartý, kúńgirttendirý",
        },
        {
            "id": 5,
            "name_en": "ARAVIA PROFESSIONAL Glow-C Enzyme Powder",
            "name_kk": "ARAVIA PROFESSIONAL Glow-C Enzımdik Pýdrasy",
            "desc_en": "Enzyme cleansing powder with papain and Vitamin C deeply cleanses, evens skin tone, and reduces pigmentation.",
            "desc_kk": "Papaın jáne S dárýmeni bar enzımdik jýyný pýdrasy terini tereń tazartady, túsin tegisep, pıgmentatsııany azaıtady.",
            "usage_en": "Pour a small amount of powder into a wet palm. Lather and apply to wet skin, avoiding the eye area. Rinse with water.",
            "usage_kk": "Pýdranyń az mólsherin dymqyl alaqanǵa quıyńyz. Kóbiktendirip, kóz aınalasynan basqa dymqyl terige jaǵyńyz. Sýmen shaıyńyz.",
            "purp_en": "Cleansing, anti-dullness",
            "purp_kk": "Tazartý, kúńgirt terige qarsy",
        },
        {
            "id": 6,
            "name_en": "ARAVIA PROFESSIONAL Sebum Free Toner",
            "name_kk": "ARAVIA PROFESSIONAL Sebum Free Toneri",
            "desc_en": "Balancing face toner for oily skin. Plant hydrolats provide toning and soothing effects. Salicylic acid promotes exfoliation.",
            "desc_kk": "Maıly terige arnalǵan tepe-teńdik saqtaýshy toner. Ósimdik gıdrolattary tonızırleıtin jáne tynyshtandyratyn áser beredi. Salıtsıl qyshqyly qabirshaqtanýǵa kómektesedi.",
            "usage_en": "Apply toner to the skin using a cotton pad or tissue.",
            "usage_kk": "Tonerti maqta dıskisi nemese salfetka kómegimen terige jaǵyńyz.",
            "purp_en": "Matting, moisturizing, toning",
            "purp_kk": "Kúńgirttendirý, ylǵaldandyrý, tonızırleý",
        },
        {
            "id": 9,
            "name_en": "NUNKORO Watermilk Fluid-to-Cream Serum",
            "name_kk": "NUNKORO Watermilk Flıýıd-Krem Sarysýy",
            "desc_en": "Intensely moisturizing triple-action transformer serum. Adapts texture based on skin type.",
            "desc_kk": "Úsh ese áser etetin qarqyndy ylǵaldandyrǵysh transformer-sarysý. Teri túrine baılanysty tekstýrasyn beıimdeıdi.",
            "usage_en": "Apply a few drops to cleansed skin and distribute evenly.",
            "usage_kk": "Tazartylǵan terige birneshe tamshysyn jaǵyp, tegis tarańyz.",
            "purp_en": "Moisturizing, anti-aging, even tone",
            "purp_kk": "Ylǵaldandyrý, qartaıýǵa qarsy, tegis tús",
        },
        {
            "id": 10,
            "name_en": "Beauty of Joseon Revive Serum Ginseng+Snail Mucin",
            "name_kk": "Beauty of Joseon Ginseng+Snail Mucin Qalpyna Keltirýshi Sarysýy",
            "desc_en": "Serum with ginseng water and snail mucin restores skin vitality, provides deep hydration, and improves elasticity.",
            "desc_kk": "Jenshen sýy men ulý mýtsıni bar sarysý teriniń ómir súrý kúshin qalpyna keltiredi, tereń ylǵaldandyrady jáne serpimdiligin arttyrady.",
            "usage_en": "Apply 2-3 drops to face and pat gently to absorb.",
            "usage_kk": "Betke 2-3 tamshy jaǵyp, sińýi úshin jaılaap qaqqylańyz.",
            "purp_en": "Moisturizing, anti-aging, toning",
            "purp_kk": "Ylǵaldandyrý, qartaıýǵa qarsy, tonızırleý",
        },
        {
            "id": 11,
            "name_en": "Beauty of Joseon Ginseng Cleansing Oil",
            "name_kk": "Beauty of Joseon Ginseng Tazartqysh Maıy",
            "desc_en": "Cleansing oil based on soybean and ginseng oils. Gently cleanses without clogging pores.",
            "desc_kk": "Soıa jáne jenshen maılary negizinde jasalǵan tazartqysh maı. Tesikterdi bitemeı jumsaq tazartady.",
            "usage_en": "Apply 1-2 pumps to dry skin, massage, and rinse with warm water.",
            "usage_kk": "Qurǵaq terige 1-2 basymdy jaǵyp, massajdańyz jáne jyly sýmen shaıyńyz.",
            "purp_en": "Makeup removal, cleansing",
            "purp_kk": "Makııajdy ketirý, tazartý",
        },
        {
            "id": 17,
            "name_en": "Beauty of Joseon Green Plum Refreshing Toner AHA+BHA",
            "name_kk": "Beauty of Joseon Green Plum AHA+BHA Toneri",
            "desc_en": "Toner with green plum water and mung bean extract helps clear skin. Contains AHA and BHA acids for gentle exfoliation.",
            "desc_kk": "Kók alhora sýy jáne mung burshaǵy syǵyndysy bar toner terini tazartýǵa kómektesedi. Jumsaq qabirshaqtaný úshin AHA jáne BHA qyshqyldary bar.",
            "usage_en": "Apply to a cotton pad and wipe face after cleansing.",
            "usage_kk": "Tazartýdan keıin maqta dıskisine quıyp, betti súrtińiz.",
            "purp_en": "Exfoliation, moisturizing",
            "purp_kk": "Qabirshaqtaný, ylǵaldandyrý",
        },
        {
            "id": 18,
            "name_en": "Beauty of Joseon Relief Sun Rice+Probiotics",
            "name_kk": "Beauty of Joseon Relief Sun Rice+Probiotics Kremi",
            "desc_en": "Gentle sunscreen effectively protects against UVA and UVB rays. Contains rice extract.",
            "desc_kk": "Názik kúnnen qorǵaıtyn krem UVA jáne UVB sáýlelerinen tıimdi qorǵaıdy. Quramynda kúrish syǵyndysy bar.",
            "usage_en": "Apply as the last step of morning skincare routine.",
            "usage_kk": "Tańǵy kútimniń sońǵy kezeńi retinde jaǵyńyz.",
            "purp_en": "Sun protection, moisturizing",
            "purp_kk": "Kúnnen qorǵaý, ylǵaldandyrý",
        },
        {
            "id": 21,
            "name_en": "NUNKORO Charcoal Rice Cleanser",
            "name_kk": "NUNKORO Charcoal Rice Tazartqysh Geli",
            "desc_en": "Gentle gel for deep cleansing. Absorbs sebum with charcoal particles and exfoliates delicately.",
            "desc_kk": "Tereń tazartýǵa arnalǵan jumsaq gel. Kómir bólshekterimen sebumdy sińiredi jáne názik qabirshaqtandyrady.",
            "usage_en": "Apply to wet skin, massage in circles, rinse thoroughly.",
            "usage_kk": "Dymqyl terige jaǵyp, sheńberli qozǵalyspen massajdańyz, jaqsylap shaıyńyz.",
            "purp_en": "Cleansing, exfoliating",
            "purp_kk": "Tazartý, qabirshaqtandyrý",
        },
        {
            "id": 46,
            "name_en": "Round Lab Mugwort Calming Toner",
            "name_kk": "Round Lab Mugwort Tynyshtandyrǵysh Toneri",
            "desc_en": "Toner moisturizes and soothes the skin. Mugwort extract supports healthy skin appearance.",
            "desc_kk": "Toner terini ylǵaldandyrady jáne tynyshtandyrady. Jýsan syǵyndysy teriniń saý kórinisin qoldaıdy.",
            "usage_en": "Apply with palms to dry face after cleansing.",
            "usage_kk": "Tazartýdan keıin qurǵaq betke alaqanmen jaǵyńyz.",
            "purp_en": "Moisturizing, soothing",
            "purp_kk": "Ylǵaldandyrý, tynyshtandyrý",
        },
        {
            "id": 50,
            "name_en": "Round Lab 1025 Dokdo Sleeping Pack",
            "name_kk": "Round Lab 1025 Dokdo Túngi Maskasy",
            "desc_en": "Night mask combines essence and cream. Deep sea water maintains moisture balance.",
            "desc_kk": "Túngi maska essentsııa men kremdi biriktiredi. Tereń teńiz sýy ylǵal tepe-teńdigin saqtaıdy.",
            "usage_en": "Apply evenly to face as the last step of care, leave overnight.",
            "usage_kk": "Kútimniń sońǵy qadamy retinde betke tegis jaǵyp, túnge qaldyryńyz.",
            "purp_en": "Cleansing, exfoliating, restoring",
            "purp_kk": "Tazartý, qabirshaqtandyrý, qalpyna keltirý",
        },
        {
            "id": 53,
            "name_en": "Round Lab Soybean Cleansing Oil",
            "name_kk": "Round Lab Soybean Tazartqysh Maıy",
            "desc_en": "Hydrophilic oil removes makeup and impurities, nourishing dry skin with soybean extract.",
            "desc_kk": "Gıdrofıldi maı makııajdy jáne lastanýdy ketiredi, qurǵaq terini soıa syǵyndysymen qorektendiredi.",
            "usage_en": "Apply with dry hands to dry skin, massage, add water to emulsify, and rinse.",
            "usage_kk": "Qurǵaq qolmen qurǵaq terige jaǵyp, massajdańyz, sý qosyp emýlsııalańyz jáne shaıyńyz.",
            "purp_en": "Cleansing, makeup removal, nourishing",
            "purp_kk": "Tazartý, makııajdy ketirý, qorektendirý",
        },
        {
            "id": 54,
            "name_en": "Round Lab 1025 Dokdo Toner",
            "name_kk": "Round Lab 1025 Dokdo Toneri",
            "desc_en": "Toner exfoliates and moisturizes, leaving skin smooth. Contains deep sea water.",
            "desc_kk": "Toner qabirshaqtandyrady jáne ylǵaldandyrady, terini tegis etedi. Quramynda tereń teńiz sýy bar.",
            "usage_en": "Wipe skin with a cotton pad soaked in toner.",
            "usage_kk": "Tonermen dymqyldanǵan maqta dıskisimen terini súrtińiz.",
            "purp_en": "Cleansing, exfoliating, soothing",
            "purp_kk": "Tazartý, qabirshaqtandyrý, tynyshtandyrý",
        },
        {
            "id": 55,
            "name_en": "Round Lab 1025 Dokdo Cleansing Oil",
            "name_kk": "Round Lab 1025 Dokdo Tazartqysh Maıy",
            "desc_en": "Removes makeup and excess sebum while keeping skin hydrated. Contains ceramides.",
            "desc_kk": "Terini ylǵaldandyra otyryp, makııajdy jáne artyq maıdy ketiredi. Quramynda keramıdter bar.",
            "usage_en": "Massage onto dry skin to dissolve makeup, emulsify with water, then rinse.",
            "usage_kk": "Makııajdy eritý úshin qurǵaq terige massajdańyz, sýmen emýlsııalańyz, sosyn shaıyńyz.",
            "purp_en": "Cleansing, moisturizing",
            "purp_kk": "Tazartý, ylǵaldandyrý",
        },
        {
            "id": 89,
            "name_en": "ELEMIS Pro-Collagen Vitality",
            "name_kk": "ELEMIS Pro-Collagen Vitality",
            "desc_en": "Eye cream visibly reduces wrinkles, puffiness, and dark circles. Provides a lifting effect.",
            "desc_kk": "Kóz kremi ájimderdi, isinýdi jáne qara sheńberlerdi aıtarlyqtaı azaıtady. Lıftıng áserin beredi.",
            "usage_en": "Apply a thin layer to the eye area morning and evening.",
            "usage_kk": "Tańerteń jáne keshke kóz aınalasyna juqa qabatpen jaǵyńyz.",
            "purp_en": "Anti-aging",
            "purp_kk": "Qartaıýǵa qarsy",
        },
        {
            "id": 93,
            "name_en": "BEPLAIN Sunmuse Mineral Sunscreen",
            "name_kk": "BEPLAIN Sunmuse Mıneraldy Kúnnen Qorǵaıtyn Kremi",
            "desc_en": "Mineral sunscreen with zinc oxide soothes and controls sebum. SPF 50+ PA++++.",
            "desc_kk": "Tsınk oksıdi bar mıneraldy kúnnen qorǵaıtyn krem tynyshtandyrady jáne maıdy baqylaıdy. SPF 50+ PA++++.",
            "usage_en": "Apply generously to face 15 minutes before going outside.",
            "usage_kk": "Dalaǵa shyǵardan 15 mınýt buryn betke molynan jaǵyńyz.",
            "purp_en": "Sun protection, matting",
            "purp_kk": "Kúnnen qorǵaý, kúńgirttendirý",
        },
    ]

    for item in cosmetics_data:
        op.execute(
            cosmetics.update()
            .where(cosmetics.c.cosmetic_id == item["id"])
            .values(
                product_name_en=item["name_en"],
                product_name_kk=item["name_kk"],
                description_en=item["desc_en"],
                description_kk=item["desc_kk"],
                usage_en=item["usage_en"],
                usage_kk=item["usage_kk"],
                purpose_en=item["purp_en"],
                purpose_kk=item["purp_kk"],
                composition_en=cosmetics.c.composition,  # INCI (International Nomenclature of Cosmetic Ingredients)
                composition_kk=cosmetics.c.composition,
            )
        )


def downgrade() -> None:
    skin_types = table(
        "skin_types", column("skin_name_en", String), column("skin_name_kk", String)
    )

    categories = table(
        "categories",
        column("category_name_en", String),
        column("category_name_kk", String),
        column("description_en", Text),
        column("description_kk", Text),
    )

    types = table(
        "types", column("type_name_en", String), column("type_name_kk", String)
    )

    cosmetics = table(
        "cosmetics",
        column("product_name_en", String),
        column("product_name_kk", String),
        column("composition_en", Text),
        column("composition_kk", Text),
        column("description_en", Text),
        column("description_kk", Text),
        column("usage_en", Text),
        column("usage_kk", Text),
        column("purpose_en", String),
        column("purpose_kk", String),
    )

    op.execute(skin_types.update().values(skin_name_en=None, skin_name_kk=None))

    op.execute(
        categories.update().values(
            category_name_en=None,
            category_name_kk=None,
            description_en=None,
            description_kk=None,
        )
    )

    op.execute(types.update().values(type_name_en=None, type_name_kk=None))

    op.execute(
        cosmetics.update().values(
            product_name_en=None,
            product_name_kk=None,
            composition_en=None,
            composition_kk=None,
            description_en=None,
            description_kk=None,
            usage_en=None,
            usage_kk=None,
            purpose_en=None,
            purpose_kk=None,
        )
    )
