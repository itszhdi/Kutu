"""translated data

Revision ID: daf3113a6cfb
Revises: 0d70776118bd
Create Date: 2025-12-16 11:44:25.671038

"""

from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa
from sqlalchemy.sql import table, column


# revision identifiers, used by Alembic.
revision: str = "daf3113a6cfb"
down_revision: Union[str, None] = "0d70776118bd"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade():
    brands_table = table(
        "brands",
        column("brand_id", sa.Integer),
        column("address_en", sa.String),
        column("address_kk", sa.String),
        column("country_en", sa.String),
        column("country_kk", sa.String),
        column("description_en", sa.String),
        column("description_kk", sa.String),
    )

    data_updates = [
        {
            "brand_id": 1,
            "country_en": "Russia",
            "country_kk": "Reseı",
            "address_en": 'LLC "LABORATORY EXPERT", 142281, Russia, Moscow region, Protvino, Zheleznodorozhnaya st., 14.',
            "address_kk": "«LABORATORIıA EKSPERT» JShQ, 142281, Reseı, Máskeý oblysy, Protvino q., Jeleznodorojnaıa k-si, 14.",
            "description_en": "ARAVIA Professional facial skincare is high-tech innovative care and professional skin concern. Maximum effectiveness of products designed for face, neck, and decollete is achieved through a complex approach, proven recipes, and high quality standards.",
            "description_kk": "ARAVIA Professional bet terisine arnalǵan kútimi – bul joǵary tehnologıalyq ınnovatsıalyq kútim jáne terige kásibı qamqorlyq. Bet, moıyn jáne dekolte aımaǵyna arnalǵan ónimderdiń maksimaldy tıimdiligine keshendi tásil, tekserilgen retsepturalar jáne joǵary sapa standarttary arqyly qol jetkiziledi.",
        },
        {
            "brand_id": 2,
            "country_en": "Republic of Korea",
            "country_kk": "Koreıa Respýblıkasy",
            "address_en": "Suite #502, 5, Digital-ro 26-gil, Guro-gu, Republic of Korea",
            "address_kk": "Suite #502, 5, Digital-ro 26-gil, Guro-gu, Koreıa Respýblıkasy",
            "description_en": "BEAUTY OF JOSEON is a Korean cosmetic brand revealing the traditional beauty secrets of the famous Gyuhapchongseo book from the Joseon Dynasty era. The brand's products are made based on the best natural ingredients that remain unchanged throughout time, such as Korean ginseng, orchid extract, and pure spring water.",
            "description_kk": "BEAUTY OF JOSEON – Choson dınastııasy dáýirindegi belgili Gyuhapchongseo kitabynyń dástúrli sululyq qupııalaryn ashqan koreı kosmetıkalyq brendi. Brend ónimderi barlyq ýaqytta ózgermeıtin eń jaqsy tabıǵı ıngredıentter negizinde jasalǵan, mysaly koreı jensheni, orhıdeıa ekstrakti jáne taza bulaq sýy.",
        },
        {
            "brand_id": 3,
            "country_en": "Israel",
            "country_kk": "Izraıl",
            "address_en": None,
            "address_kk": None,
            "description_en": "Christina professional cosmetics is premium skin care combining modern technologies and affordable prices. Christina products are presented in many professional lines and effective home care products, allowing skin to be maintained in ideal condition at the salon and at home.",
            "description_kk": "Christina kásibı kosmetıkasy – bul zamanaýı tehnologıalar men qoljetimdi baǵany úılestiretin terige arnalǵan premıým-kútim. Christina ónimderi kóptegen kásibı jelilermen jáne úı jaǵdaıyndaǵy kútimge arnalǵan tıimdi quraldarmen usynylǵan, bul terini salonda jáne úıde tamasha kúıde ustap turýǵa múmkindik beredi.",
        },
        {
            "brand_id": 4,
            "country_en": "United Kingdom",
            "country_kk": "Uly Brıtanııa",
            "address_en": None,
            "address_kk": None,
            "description_en": "Elemis is the #1 luxury skincare brand in the UK. It conquered the beauty world by creating effective high-quality anti-aging products aimed at preserving skin youth and preventing age-related changes. Each revolutionary product formula is an innovative combination of science and nature, developed by a professional team of scientists and skincare experts. Combining valuable natural components and highly active substances such as peptides and antioxidants, Elemis creates advanced formulas that undergo thorough clinical testing, guaranteeing impressive visible results. The Elemis brand has won numerous awards, and the absolute bestseller Pro-Collagen Marine Cream is purchased every 8 seconds worldwide.",
            "description_kk": "Elemis – Uly Brıtanııadaǵy №1 lıýks klasty kosmetıka brendi. Ol teriniń jastyǵyn saqtaýǵa jáne jasqa baılanysty ózgeristerdiń aldyn alýǵa baǵyttalǵan joǵary sapaly tıimdi antı-qartaıý ónimderin jasaý arqyly sululyq álemin jaýlap aldy. Árbir revolıýtsıalyq ónim formulasy – ǵalymdar men teri kútimi boıynsha sarapshylardyń kásibı komandasy ázirlegen ǵylym men tabıǵattyń ınnovatsıalyq úılesimi. Baǵaly tabıǵı komponentter men peptıdter jáne antıoksıdantar sııaqty joǵary belsendi zattardy úılestire otyryp, Elemis tańqalaralyq kórinetin nátıjelerge kepildik beretin, muqııat klınıkalyq synaqtan ótetin ozyq formulalardy jasaıdy. Elemis brendi kóptegen marapattarǵa ıe boldy, al Pro-Collagen Marine Cream absolıýtti bestselleri álemde ár 8 sekýnd saıyn satyp alynady.",
        },
        {
            "brand_id": 5,
            "country_en": "Republic of Korea",
            "country_kk": "Koreıa Respýblıkasy",
            "address_en": "4F, 145, Doosan-daewoo, Gangnam-gu, Seoul, Republic of Korea",
            "address_kk": "4F, 145, Doosan-daewoo, Gangnam-gu, Seýl, Koreıa Respýblıkasy",
            "description_en": "BEPLAIN is a modern Korean facial skincare brand that focuses on creating products capable of making the skincare process pleasant and stress-free. The brand's mission is to provide the skin with joy, pleasure, and visible results, awakening the desire to constantly care for its health and beauty.",
            "description_kk": "BEPLAIN – teri kútimi protsesin unamdy jáne kúızelissiz etýge qabiletti ónimderdi jasaýǵa nazar aýdaratyn bet kútimine arnalǵan zamanaýı koreı kosmetıkasy brendi. Brendtiń mıssııasy – terige qýanysh, lázzat jáne kórinetin nátıjeler berý, onyń densaýlyǵy men sululyǵyna úzdiksiz qamqorlyq jasaýǵa degen umtylysty oıatý.",
        },
        {
            "brand_id": 8,
            "country_en": "Sweden",
            "country_kk": "Shvetsııa",
            "address_en": "CRB S.A., Route du Verney 1, 1070 Puidoux, Sweden",
            "address_kk": "CRB S.A., Route du Verney 1, 1070 Puidoux, Shvetsııa",
            "description_en": "Created by nature, improved by science, expressed through art — this is the okolo philosophy. The brand creates products for those who value freedom and notice beauty around them. Here you will find natural care for body, face, and hair, eco-friendly packaging and refills to harm the planet less, and other goods.",
            "description_kk": "Tabıǵatpen jasalǵan, ǵylymmen jaqsartylǵan, óner arqyly kórsetilgen — bul okolo fılosofııasy. Brend bostandyqty baǵalaıtyn jáne aınalasyndaǵy sululyqty baıqaıtyndar úshin ónimder jasaıdy. Bul jerde siz denege, betke jáne shashqa arnalǵan tabıǵı kútimdi, planetarǵa az zııan keltirý úshin ekologıalyq qaptamalar men refılderdi jáne basqa da taýarlardy tabasyz.",
        },
        {
            "brand_id": 9,
            "country_en": "Republic of Korea",
            "country_kk": "Koreıa Respýblıkasy",
            "address_en": "Intercos Korea Inc. 40-38, Gajangsaneopseobuk-ro, Osan-si, Gyeonggi-do (Gajang-dong), Republic of Korea",
            "address_kk": "Intercos Korea Inc. 40-38, Gajangsaneopseobuk-ro, Osan-si, Gyeonggi-do (Gajang-dong), Koreıa Respýblıkasy",
            "description_en": '"NUN" in the brand name translates from Korean as "snow": white, pristine, uncompromising. Snow personifies the brand\'s philosophy: nothing superfluous — only clean formulas without unjustified additives and aggressive ingredients. When creating products, we rely on scientific data and research, using active ingredients with proven effectiveness and advanced production technologies. Our goal is to help you confidently navigate the world of skincare cosmetics so that skincare becomes simple and understandable. We are convinced that the right choice is a conscious choice, so together with beauty experts, the brand team creates a knowledge base and shares materials about skin health on official pages. Get to know your skin closer with NUNKORO.',
            "description_kk": "Brend ataýyndaǵy «NUN» sózi koreı tilinen aýdarǵanda «qar» degendi bildiredi: aq, taza, ymyrasyz. Qar brend fılosofııasyn beıneleıdi: artyq eshteńe joq — negizsiz qospalarsyz jáne agressıvti ıngredıenttersiz tek taza formulalar. Ónimderdi jasaý kezinde biz ǵylymı derekter men zertteýlerge súıenemiz, tıimdiligi daledengen belsendi ıngredıentterdi jáne ozyq óndiris tehnologıalaryn qoldanamyz. Bizdiń maqsatymyz — teri kútimi qarapaıym ári túsinikti bolýy úshin sizge kútim kosmetıkasy áleminde senimdi baǵyt-baǵdar alýǵa kómektesý. Biz durys tańdaý — bul sanaly tańdaý ekenine senimdimiz, sondyqtan sululyq salasyndaǵy sarapshylarmen birge brend komandasy bilim bazasyn jasaıdy jáne resmı paraqshalarda teri densaýlyǵy týraly materıaldarmen bólisedi. NUNKORO-men birge óz terińizben jaqynyraq tanysyńyz.",
        },
        {
            "brand_id": 10,
            "country_en": "Republic of Korea",
            "country_kk": "Koreıa Respýblıkasy",
            "address_en": "SEORIN COMPANY Co., Ltd., 361, Chuncheonsunhwan-ro, Dong-myeon, Chuncheon-si, Gangwon-do, Republic of Korea",
            "address_kk": "SEORIN COMPANY Co., Ltd., 361, Chuncheonsunhwan-ro, Dong-myeon, Chuncheon-si, Gangwon-do, Koreıa Respýblıkasy",
            "description_en": "Round Lab is a young Korean brand, on the market since 2017, immediately gained popularity and is the winner of many beauty nominations in South Korea. The main idea of the brand is the creation of effective products for eliminating specific skin problems, preserving youth and natural skin radiance as long as possible. The creators of the brand Round Lab use fresh and high-quality raw materials collected directly in South Korea. For example, birch juice is extracted in Inje province, mugwort from the sea coast of Geomundo island, and black soybeans from Jeongseon county.",
            "description_kk": "Round Lab – 2017 jyldan beri naryqta bolǵan, birden tanymaldylyqqa ıe bolyp, Ońtústik Koreıadaǵy sululyq salasyndaǵy kóptegen nomınatsıalardyń jeńimpazy atanǵan jas koreı brendi. Brendtiń negizgi ıdeıasy — teridegi naqty máselelerdi joıýǵa, jastyqty jáne teriniń tabıǵı jarqyraýyn múmkindiginshe uzaq saqtaýǵa arnalǵan tıimdi quraldardy jasaý. Round Lab brendin jasaýshylar tikeleı Ońtústik Koreıa aýmaǵynda jınalatyn jańa jáne joǵary sapaly shıkizatty paıdalanady. Mysaly, qaıyń shyryny Inje provıntsııasynda, jýsan — Komundo araly teńiz jaǵalaýynan, al qara soıa Chonson ýezinen alynady.",
        },
    ]

    for row in data_updates:
        op.execute(
            brands_table.update()
            .where(brands_table.c.brand_id == row["brand_id"])
            .values(
                address_en=row["address_en"],
                address_kk=row["address_kk"],
                country_en=row["country_en"],
                country_kk=row["country_kk"],
                description_en=row["description_en"],
                description_kk=row["description_kk"],
            )
        )


def downgrade():
    brands_table = table(
        "brands",
        column("brand_id", sa.Integer),
        column("address_en", sa.String),
        column("address_kk", sa.String),
        column("country_en", sa.String),
        column("country_kk", sa.String),
        column("description_en", sa.String),
        column("description_kk", sa.String),
    )

    ids_to_revert = [1, 2, 3, 4, 5, 8, 9, 10]

    op.execute(
        brands_table.update()
        .where(brands_table.c.brand_id.in_(ids_to_revert))
        .values(
            address_en=None,
            address_kk=None,
            country_en=None,
            country_kk=None,
            description_en=None,
            description_kk=None,
        )
    )
