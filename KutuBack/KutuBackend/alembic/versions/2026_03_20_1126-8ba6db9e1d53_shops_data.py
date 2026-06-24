"""shops_data

Revision ID: 8ba6db9e1d53
Revises: a32c227cd9a6
Create Date: 2026-03-20 11:26:18.266435

"""

from typing import Sequence, Union
from alembic import op
import sqlalchemy as sa
from sqlalchemy.sql import table, column

# revision identifiers, used by Alembic.
revision: str = "8ba6db9e1d53"
down_revision: Union[str, None] = "a32c227cd9a6"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


SHOPS_DATA = [
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230936-birch-juice-moisturizing-pad",
        "cosmetic_id": 1,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-toner-pedy-ul-trauvlazhnjajuschie-pedy-s-sokom-berjozy-150-ml-144070311/?c=710000000",
        "cosmetic_id": 1,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/375665975/detail.aspx",
        "cosmetic_id": 1,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230934-birch-juice-moisturizing-cleanser",
        "cosmetic_id": 2,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-ochischajuschaja-penka-birch-juice-moisturizing-cleanser-s-berjozovym-sokom-penka-150-ml-139391520/?c=710000000",
        "cosmetic_id": 2,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-uvlazhnyayushchaya-gel-penka-dlya-umyvaniya-i-snyatiya-makiyazha-s-berezovym-sokom-i-2939811893/?at=oZt6GJ4LxtBMw1D9i42773AtBN7QP9cMKBqkBuKDLp1n",
        "cosmetic_id": 2,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/583153231/detail.aspx",
        "cosmetic_id": 2,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230945-soybean-serum",
        "cosmetic_id": 3,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-syvorotka-syvorotka-dlja-litsa-round-lab-soybean-serum-dlja-litsa-50-ml-157337285/?c=710000000",
        "cosmetic_id": 3,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-pitatelnaya-syvorotka-s-chernoy-soey-i-kompleksom-vitaminov-b-soybean-serum-50-ml-2756034820/?at=Rltyl8Vk7sjLy4L8i3pvoYZcZ8vpgWH2EO9y6H65LNO0",
        "cosmetic_id": 3,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/375635339/detail.aspx",
        "cosmetic_id": 3,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000028621-anti-acne-gel-cleanser",
        "cosmetic_id": 4,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/aravia-anti-acne-gel-250-ml-105851894/?c=710000000",
        "cosmetic_id": 4,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/aravia-professional-gel-ochishchayushchiy-dlya-zhirnoy-i-problemnoy-kozhi-anti-acne-gel-cleanser-295727504/?at=PjtJmqlrycm4738quALWXPqFKAM2AntZ5k73ZTz9AGqO",
        "cosmetic_id": 4,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/36328867/detail.aspx",
        "cosmetic_id": 4,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000004194-glow-c-enzyme-powder",
        "cosmetic_id": 5,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/aravia-glow-c-enzimnaja-pudra-150-ml-102386493/?c=710000000",
        "cosmetic_id": 5,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/aravia-professional-enzimnaya-pudra-dlya-umyvaniya-s-vitaminom-s-glow-c-enzyme-powder-150-ml-189142316/?at=46tRWGoQLh34K7KyCYYLyNyc5EDq8YHZ08WNKCgBLy9J",
        "cosmetic_id": 5,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/14497973/detail.aspx",
        "cosmetic_id": 5,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19760342386-sebum-free-toner",
        "cosmetic_id": 6,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/aravia-toner-sebum-free-150-ml-101827446/?c=710000000",
        "cosmetic_id": 6,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/aravia-professional-toner-dlya-litsa-balansiruyushchiy-s-salitsilovoy-kislotoy-sebum-free-toner-149460046/?at=jYtZJk9Mpfn0wyx1CAgwP45cWOJVwPfn0EQ36f3l6EPn",
        "cosmetic_id": 6,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/7422268/detail.aspx",
        "cosmetic_id": 6,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000015721-pore-balance-toner",
        "cosmetic_id": 7,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/aravia-professional-tonik-pore-balance-toner-150-ml-102937610/?c=710000000&tab=reviews",
        "cosmetic_id": 7,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/aravia-professional-tonik-dlya-litsa-ochishchayushchiy-protiv-chernyh-tochek-i-komedonov-dlya-302927737/?at=79tn69qx3FQB6yXLUOrnP21IQPQ3kzHz5wRRmCEno3PZ&from_sku=300721609&oos_search=false",
        "cosmetic_id": 7,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/36923874/detail.aspx",
        "cosmetic_id": 7,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000051884-multi-protection-sun-cream",
        "cosmetic_id": 8,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/aravia-krem-multi-protection-spf30-dlja-litsa-dlja-zony-dekol-te-100-ml-117496864/?c=710000000",
        "cosmetic_id": 8,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/aravia-professional-solntsezashchitnyy-uvlazhnyayushchiy-krem-dlya-litsa-multi-protection-sun-cream-539963934/?at=nRtrLQ5qMCzlgB26UNnxz6Dt2KlPX1SYAGK74F7MEp1A",
        "cosmetic_id": 8,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/214777908/detail.aspx",
        "cosmetic_id": 8,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000339563-watermilk-fluid-to-cream-serum",
        "cosmetic_id": 9,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/mnogofunktsionalnaya-transformiruyushchayasya-syvorotka-flyuid-nunkoro-watermilk-fluid-to-3127204352/?at=LZtlO5vpEcrPBkoZsz1mg2lFJKwMxyfkMllmmCWA6mJk",
        "cosmetic_id": 9,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/434299028/detail.aspx",
        "cosmetic_id": 9,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225148-revive-serum-ginseng-snail-mucin",
        "cosmetic_id": 10,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-repair-serum-ginseng-snail-mucin-syvorotka-30-ml-101389475/?c=710000000&tab=reviews",
        "cosmetic_id": 10,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/vosstanavlivayushchaya-syvorotka-dlya-litsa-s-zhenshenem-i-mutsinom-ulitki-beauty-of-joseon-revive-259465513/?at=qQtJrGWPmc5YkB79u8RG09ZIP1LjpAslEQAL6cO6MAkk",
        "cosmetic_id": 10,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/162044845/detail.aspx",
        "cosmetic_id": 10,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225157-ginseng-cleansing-oil",
        "cosmetic_id": 11,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-beauty-of-joseon-ginseng-cleansing-oil-gidrofil-noe-maslo-s-zhen-shenem-gidrofil-noe-maslo-210-ml-144364223/?c=710000000",
        "cosmetic_id": 11,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/beauty-of-joseon-gidrofilnoe-maslo-dlya-snyatiya-makiyazha-ginseng-cleansing-oil-210-ml-2904459793/?at=VvtzK1vLOIM22AMvcgVZWjECmVrEDBSDAVgK2FYKxQpX",
        "cosmetic_id": 11,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/195768946/detail.aspx",
        "cosmetic_id": 11,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225156-revive-eye-serum-ginseng-retinal",
        "cosmetic_id": 12,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-krem-beauty-of-joseon-revive-eye-serum-ginseng-retinal-dlja-litsa-dlja-oblasti-vokrug-glaz-30-ml-157157045/?c=710000000",
        "cosmetic_id": 12,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/beauty-of-joseon-krem-dlya-kozhi-vokrug-glaz-koreya-revive-eye-serum-ginseng-retinal-30-ml-koreya-3428298060/?at=x6tP0Ky39c0y7KypFDKvGKqu5O0lDlf1pKjoqSAl0y76",
        "cosmetic_id": 12,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/209419323/detail.aspx",
        "cosmetic_id": 12,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225150-apricot-blossom-peeling-gel",
        "cosmetic_id": 13,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-piling-apricot-blossom-100-ml-103217624/?c=710000000",
        "cosmetic_id": 13,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/beauty-of-joseon-apricot-blossom-peeling-gel-piling-gommazh-s-ekstraktom-yaponskogo-abrikosa-100ml-2656566107/?at=MZtv8GgARiJ03rzBijxgywJimJWmxWH5J044qCKJ4qzm",
        "cosmetic_id": 13,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/192603481/detail.aspx",
        "cosmetic_id": 13,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225145-ginseng-essence-water",
        "cosmetic_id": 14,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-toner-ginseng-essence-water-150-ml-101387914/?c=710000000",
        "cosmetic_id": 14,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/beauty-of-joseon-koreyskiy-toner-dlya-litsa-s-zhenshenem-ginseng-essence-water-150-ml-266326778/?at=99trKPvpMcOxK4ZEIw5WEVniMQQJkEClvOpZ6FNYOXgM",
        "cosmetic_id": 14,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/163732724/detail.aspx",
        "cosmetic_id": 14,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225152-radiance-cleansing-balm",
        "cosmetic_id": 15,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-cleansing-balm-gidrofil-nyi-scherbet-100-ml-145184916/?c=710000000",
        "cosmetic_id": 15,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/gidrofilnyy-balzam-beauty-of-joseon-s-risom-i-probiotikami-radiance-cleansing-balm-100-ml-1200535141/?at=NOtwx1AGEcLA4y2nsMjqMxQirA46RKh0WNpLkc7pjDN1",
        "cosmetic_id": 15,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/160854757/detail.aspx",
        "cosmetic_id": 15,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225146-calming-serum-green-tea-panthenol",
        "cosmetic_id": 16,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-syvorotka-antioksidantnaja-uspokaivajuschaja-syvorotka-calming-serum-green-tea-panthenol-dlja-litsa-30-ml-147156096/?c=710000000",
        "cosmetic_id": 16,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/beauty-of-joseon-antioksidantnaya-uspokaivayushchaya-syvorotka-calming-serum-green-tea-panthenol-2657745836/?at=ywtAWEgR0hvjmy7wSzm0g2KHWrQlKxSzNDKDMhrrzZox",
        "cosmetic_id": 16,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/259027019/detail.aspx",
        "cosmetic_id": 16,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225144-green-plum-refreshing-toner-aha-bha",
        "cosmetic_id": 17,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-toner-green-plum-refreshing-toner-aha-bha-150-ml-109670607/?c=710000000",
        "cosmetic_id": 17,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/beauty-of-joseon-osvezhayushchiy-kislotnyy-tonik-s-zelenoy-slivoy-green-plum-refreshing-toner-2658480878/?at=MZtv8GgARiQmDK1Xhlw4Xx4HN2NP0Kf1WX08ytJQK37w",
        "cosmetic_id": 17,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/265690079/detail.aspx",
        "cosmetic_id": 17,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000225153-relief-sun-rice-probiotics",
        "cosmetic_id": 18,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beauty-of-joseon-krem-relief-sun-rice-probiotics-spf50-pa-dlja-litsa-50-ml-135518474/?c=710000000",
        "cosmetic_id": 18,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/solntsezashchitnyy-krem-s-probiotikami-beauty-of-joseon-relief-sun-rice-probiotics-spf-50-pa-50ml-3173362902/?at=NOtwx1AGEcJvE4mjiYglJ3QU8VygVSLE52kjUlXYr3g",
        "cosmetic_id": 18,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/160442923/detail.aspx",
        "cosmetic_id": 18,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000360496-aquafill-rehydrating-cream",
        "cosmetic_id": 19,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/ultrauvlazhnyayushchiy-krem-dlya-litsa-nunkoro-aquafill-rehydrating-cream-3127247211/?at=NOtwx1AGEc7p4Rx8cEXMx8RtMxGZVxULAWDkrsPYy5Br",
        "cosmetic_id": 19,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000360494-smoothing-eraser-peel-gel",
        "cosmetic_id": 20,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/myagkiy-otshelushivayushchiy-gel-skatka-nunkoro-smoothing-eraser-peel-gel-3123236931/?at=Z8tXRyEpDhjpDvqqsQ89PpEu3GzE5cA214gESAVLozA",
        "cosmetic_id": 20,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.kg/catalog/434260981/detail.aspx",
        "cosmetic_id": 20,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000339562-charcoal-rice-cleanser",
        "cosmetic_id": 21,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/gel-dlya-umyvaniya-nunkoro-charcoal-rice-cleanser-3123187303/?at=OgtEXoJy0IEG7KBvuYk8wVEuJzmWZ5u5xrp6yfz9M0RW",
        "cosmetic_id": 21,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/434287047/detail.aspx",
        "cosmetic_id": 21,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000360497-phyto-power-active-eye-cream",
        "cosmetic_id": 22,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/peptidnyy-krem-dlya-kozhi-vokrug-glaz-nunkoro-phyto-power-active-eye-cream-3123267076/?at=28t0GAv9RIB8pRqAuWklYDktPvJXO8urWO2rZuRExKM4",
        "cosmetic_id": 22,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.kg/catalog/757317352/detail.aspx",
        "cosmetic_id": 22,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000360498-trouble-relief-treatment",
        "cosmetic_id": 23,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/seboreguliruyushchiy-krem-protiv-nesovershenstv-kozhi-nunkoro-trouble-relief-treatment-3127267658/?at=MZtv8GylMhP1GW8NCPjGVlEin7Y5JQHnwoR0Whl9rA8n",
        "cosmetic_id": 23,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000339561-nutriboost-2-in-1-daily-essence",
        "cosmetic_id": 24,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/ultrapitatelnaya-essentsiya-dlya-litsa-2-v-1-nunkoro-nutriboost-2-in-1-daily-essence-3127230160/?at=16tLmKAR2h41lG89CLqPGR0SLBXvgvurlzoKrIPmq2VO",
        "cosmetic_id": 24,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000360486-cleancare-micellar-water",
        "cosmetic_id": 25,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/mitsellyarnaya-voda-nunkoro-cleancare-micellar-water-3127254387/?at=gpt4Wn1kOiAK701vUnL92GXIxVR6M7Unq53pRu6DjmL4",
        "cosmetic_id": 25,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/808340923/detail.aspx",
        "cosmetic_id": 25,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000028594-intensive-moisture",
        "cosmetic_id": 26,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/aravia-krem-intensive-moisture-mochevina-10-dlja-litsa-100-ml-119227656/?c=710000000",
        "cosmetic_id": 26,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/aravia-professional-krem-dlya-litsa-intensivno-uvlazhnyayushchiy-s-mochevinoy-intensive-1108305581/?at=pZtpLP0D1SD1Jx1CEKBpK5iW34YN6hOA3kp9ugVN51x",
        "cosmetic_id": 26,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/170551175/detail.aspx",
        "cosmetic_id": 26,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000136079-illustrious-mask",
        "cosmetic_id": 27,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/maska-dlja-litsa-christina-krem-illustrious-mask-75-ml-19600335/?c=710000000",
        "cosmetic_id": 27,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-illustrious-mask-maska-dlya-litsa-maska-osvetlyayushchaya-75-ml-163201550/?at=OgtEXoLGzhXqzJQrcXRJ31kuovPr1ZF0Wn0A3IKyMRyG",
        "cosmetic_id": 27,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270565836/detail.aspx",
        "cosmetic_id": 27,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000136073-illustrious-cleanser",
        "cosmetic_id": 28,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-illustrious-gel-300-ml-21900234/?c=710000000",
        "cosmetic_id": 28,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/gel-dlya-umyvaniya-s-ana-gel-dlya-umyvaniya-litsa-christina-illustrious-cleanser-300-ml-163201538/?at=PjtJmq1l8c619YXoCn4QN6OUnp0PpVSq6xOB0UGMNOEY",
        "cosmetic_id": 28,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270554304/detail.aspx",
        "cosmetic_id": 28,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000009473-forever-young-moisturizing-facial-wash-ph-7-8-8-8",
        "cosmetic_id": 29,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-forever-young-moisturizing-gel-300-ml-21900135/?c=710000000",
        "cosmetic_id": 29,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-forever-young-moisturizing-facial-wash-uvlazhnyayushchiy-gel-dlya-umyvaniya-litsa-300-ml-149723397/?at=Brtzm3XoptK4L9GXhlj87KvIl648j2C73NMmqfGPmgJq",
        "cosmetic_id": 29,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270554308/detail.aspx",
        "cosmetic_id": 29,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000136074-illustrious-night-eye-cream",
        "cosmetic_id": 30,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-krem-illustrious-night-eye-cream-dlja-oblasti-vokrug-glaz-15-ml-122012768/?c=710000000",
        "cosmetic_id": 30,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-illustrious-night-eye-cream-omolazhivayushchiy-nochnoy-krem-dlya-kozhi-vokrug-glaz-15-ml-163201554/?at=Brtzm3XoptkoWx8cky29XJFnlWyNMcy8pE53IDDM8Vv",
        "cosmetic_id": 30,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270560329/detail.aspx",
        "cosmetic_id": 30,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000009464-comodex-soothe-regulate-mask",
        "cosmetic_id": 31,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/maska-dlja-litsa-christina-krem-comodex-soothe-regulate-mask-75-ml-19600217/?c=710000000",
        "cosmetic_id": 31,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-comodex-soothe-regulate-mask-uspokaivayushchaya-seboreguliruyushchaya-maska-maska-149724477/?at=Y7tjZPW8EhMrzmYvI7lPgPmULgDKvMHxO3ovxcLOrkgB",
        "cosmetic_id": 31,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/712980782/detail.aspx",
        "cosmetic_id": 31,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000136084-illustrious-toner",
        "cosmetic_id": 32,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-tonik-illustrious-300-ml-17700553/?c=710000000",
        "cosmetic_id": 32,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-illustrious-toner-vosstanavlivayushchiy-tonik-dlya-litsa-300-ml-1928617109/?at=J8tgzPWX3I5pk7QXf3xGjxjh9nq0mPsXxjyOYHNN6X1R",
        "cosmetic_id": 32,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270572457/detail.aspx",
        "cosmetic_id": 32,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000410914-nuance-red-clover-tightening",
        "cosmetic_id": 33,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/maska-dlja-litsa-christina-krem-liftingovaja-maska-s-ekstraktom-krasnogo-klevera-christina-nuance-red-clover-tightening-mask-75-ml-129586472/?c=710000000",
        "cosmetic_id": 33,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/nuance-red-clover-tightening-mask-liftingovaya-maska-s-ekstraktom-krasnogo-klevera-50-ml-1760974947/?at=vQtrgonXpsQQywzkU7BVP0OHWyo47vFwowJMZUv20LqM",
        "cosmetic_id": 33,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/284308443/detail.aspx",
        "cosmetic_id": 33,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000009474-forever-young-moisture-fusion-serum",
        "cosmetic_id": 34,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/syvorotka-dlja-intensivnogo-uvlazhnenija-christina-forever-young-30-ml-17700392/?c=710000000",
        "cosmetic_id": 34,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-forever-young-moisture-fusion-serum-syvorotka-dlya-intensivnogo-uvlazhneniya-syvorotka-149643831/",
        "cosmetic_id": 34,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000136089-hydra-lactic-night-repair",
        "cosmetic_id": 35,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-krem-line-repair-hydra-lactic-night-repair-dlja-litsa-60-ml-105904831/?c=710000000",
        "cosmetic_id": 35,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-line-repair-hydra-vosstanavlivayushchiy-nochnoy-krem-dlya-litsa-s-molochnoy-kislotoy-60-ml-1916467641/?at=w0tgQXEpJImZvR4pC2qzooktq9QqY6HrnMvz5FpWY9qK",
        "cosmetic_id": 35,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270560322/detail.aspx",
        "cosmetic_id": 35,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000129639-hydra-theraskin-ha",
        "cosmetic_id": 36,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-syvorotka-line-repair-hydra-theraskin-ha-dlja-litsa-30-ml-105904867/?c=710000000",
        "cosmetic_id": 36,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-line-repair-hydra-theraskin-ha-regeneriruyushchaya-uvlazhnyayushchaya-syvorotka-dlya-litsa-1914386830/?at=99trKPW1Ls2MwXzWcrEKX8qUY2VzJAsAoJqmmT3kQRyG",
        "cosmetic_id": 36,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/803481286/detail.aspx",
        "cosmetic_id": 36,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000009451-bio-phyto-balancing",
        "cosmetic_id": 37,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-krem-biophyto-balancing-cream-dlja-litsa-75-ml-104869214/?c=710000000",
        "cosmetic_id": 37,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-bio-phyto-balancing-cream-balansiruyushchiy-krem-krem-dlya-litsa-75-ml-149724858/?at=nRtrLQAQzSoxD9jNCEA8G43S6ZVLP9Sk6j43YFAgrvz8",
        "cosmetic_id": 37,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270560282/detail.aspx",
        "cosmetic_id": 37,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000009462-comodex-hydrate-restore-serum",
        "cosmetic_id": 38,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-syvorotka-comodex-hydrate-restore-dlja-litsa-30-ml-17700379/?c=710000000",
        "cosmetic_id": 38,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-comodex-hydrate-restore-serum-uvlazhnyayushchaya-vosstanavlivayushchaya-syvorotka-30-ml-149724544/?at=lRt6KD0DyuyJxXw2foBQP4NC5JzAVhWKJA59FmY1LxD",
        "cosmetic_id": 38,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270570277/detail.aspx",
        "cosmetic_id": 38,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000009471-forever-young-purifying-toner-ph-9-0-10-5",
        "cosmetic_id": 39,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-toner-forever-young-purifying-300-ml-17700393/?c=710000000",
        "cosmetic_id": 39,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-forever-young-purifying-toner-ochishchayushchiy-tonik-300-ml-149723159/?at=ywtAWEqEgcL0gRK6T3Kw0qkcmPRmB5iLPEA9Xtm26X21",
        "cosmetic_id": 39,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270572463/detail.aspx",
        "cosmetic_id": 39,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000009457-bio-phyto-anti-rougeurs-mask",
        "cosmetic_id": 40,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/maska-dlja-litsa-christina-krem-bio-phyto-anti-rougeurs-75-ml-19600206/?c=710000000",
        "cosmetic_id": 40,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-bio-phyto-anti-rougeurs-mask-protivokuperoznaya-maska-maska-dlya-litsa-75-ml-149724860/?at=pZtpLP1PGHEmww0WT7ORE4mIoBj4nZcjN3yqhYNo2lO",
        "cosmetic_id": 40,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270565846/detail.aspx",
        "cosmetic_id": 40,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000129608-glow-light-capture-eye-cream",
        "cosmetic_id": 41,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-line-repair-glow-light-capture-eye-cream-krem-dlya-kozhi-vokrug-glaz-siyayushchiy-vzglyad-1916467525/?at=qQtJrGKGDc4r9w9XI01x1WRc9B5X3cJAEKEOFEYx37Q",
        "cosmetic_id": 41,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270560341/detail.aspx",
        "cosmetic_id": 41,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000009472-forever-young-balancing-toner-ph-3-2-3-7",
        "cosmetic_id": 42,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-toner-forever-young-balancing-300-ml-17700390/?c=710000000",
        "cosmetic_id": 42,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/balansiruyushchiy-tonik-christina-forever-young-300-ml-149665110/?at=EqtkGKVKmFjDwQw1Tr0nyKKUk2wW6yF31DrZjcqjwvoA",
        "cosmetic_id": 42,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270572462/detail.aspx",
        "cosmetic_id": 42,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000129613-fix-antioxidant-assist-spf50",
        "cosmetic_id": 43,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-krem-line-repair-fix-antioxidant-assist-spf50-dlja-litsa-60-ml-105904629/?c=710000000",
        "cosmetic_id": 43,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/christina-line-repair-fix-antioxidant-assist-spf50-antioksidantnyy-krem-flyuid-dlya-litsa-spf50-1739288880/?at=28t0GAPAvsW9xnzlc6q2npLhzjq6rzTWDgNB6SxZPYZG",
        "cosmetic_id": 43,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/270560307/detail.aspx",
        "cosmetic_id": 43,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000410913-nuance-protective-day-wear",
        "cosmetic_id": 44,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-krem-zaschitnyi-dnevnoi-krem-spf-30-christina-nuance-protective-day-wear-spf-30-dlja-litsa-dlja-oblasti-vokrug-glaz-dlja-zony-dekol-te-75-ml-129585936/?c=710000000",
        "cosmetic_id": 44,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/nuance-protective-day-wear-spf-30-zashchitnyy-dnevnoy-krem-spf-30-75-ml-1760961652/?at=Brtzm3p31Iq8EJnUy0rNzQsnpjv7Mcox8nkQIkK7g1Q",
        "cosmetic_id": 44,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/284294300/detail.aspx",
        "cosmetic_id": 44,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000410911-nuance-absolute-immortelle",
        "cosmetic_id": 45,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/christina-syvorotka-nuance-absolute-immortelle-dlja-litsa-30-ml-129680998/?c=710000000",
        "cosmetic_id": 45,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/nuance-absolute-immortelle-omolazhivayushchaya-syvorotka-s-ekstraktom-immorteli-30-ml-1760868457/?at=K8tZw0z0ls78346Xh2DoWlrCrV4Eh9ELkEVtr5VMGJ",
        "cosmetic_id": 45,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/282997899/detail.aspx",
        "cosmetic_id": 45,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230939-mugwort-calming-toner",
        "cosmetic_id": 46,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-toner-mugwort-calming-300-ml-104060304/?c=710000000",
        "cosmetic_id": 46,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-uvlazhnyayushchiy-i-uspokaivayushchiy-toner-dlya-litsa-ot-pryshchey-dlya-zhirnoy-kozhi-s-2928748583/?at=ywtAWEqEgc5pP10nSYRlEMVh3RllJXcm68ovKUk252An",
        "cosmetic_id": 46,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/455456221/detail.aspx",
        "cosmetic_id": 46,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230949-soybean-nourishing-cream",
        "cosmetic_id": 47,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-krem-soybean-nourishing-dlja-litsa-80-ml-105264937/?c=710000000",
        "cosmetic_id": 47,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-krem-dlya-litsa-pitatelnyy-s-ekstraktom-chernoy-soi-soybean-nourishing-cream-80-ml-2973588423/?at=nRtrLQAQzSjvX0q6HY7ElExsZmBWB6twnBWxXT7VwBGz",
        "cosmetic_id": 47,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/212798839/detail.aspx",
        "cosmetic_id": 47,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230952-birch-juice-moisturizing-serum",
        "cosmetic_id": 48,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-syvorotka-birch-juice-moisturizing-serum-dlja-litsa-50-ml-157022830/?c=710000000",
        "cosmetic_id": 48,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-uvlazhnyayushchaya-syvorotka-dlya-litsa-s-berezovym-sokom-birch-juice-moisturizing-serum-1756629046/?at=jYtZJkKk2sOwwOw7CJzqZrPsEpr2RzUpN6mPRi2DK7Yj",
        "cosmetic_id": 48,
    },
    {
        "shop_name": "Widberries",
        "link": "https://www.wildberries.ru/catalog/212962088/detail.aspx",
        "cosmetic_id": 48,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230932-birch-juice-moisturizing-toner",
        "cosmetic_id": 49,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-toner-round-lab-birch-juice-moisturizing-toner-uvlazhnjajuschii-toner-s-berjozovym-sokom-300-ml-300-ml-154817257/?c=710000000",
        "cosmetic_id": 49,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-toner-dlya-litsa-uvlazhnyayushchiy-birch-juice-moisturizing-toner-300-ml-2904459921/?at=nRtrLQAQzSE8QL2AsO00GN3ioMgLLnSLEmVlrT15VNPK",
        "cosmetic_id": 49,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/259968783/detail.aspx",
        "cosmetic_id": 49,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230928-1025-dokdo-sleeping-pack",
        "cosmetic_id": 50,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/search/?text=Round%20Lab%201025%20Dokdo%20Sleeping%20Pack&q=%3AavailableInZones%3AMagnum_ZONE5&sort=relevance&filteredByCategory=false&sc=",
        "cosmetic_id": 50,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-nochnaya-uvlazhnyayushchaya-maska-dlya-litsa-s-morskoy-vodoy-1025-dokdo-sleeping-pack-1755706435/?at=MZtv8GMGgsRllPxGUNmOvzWCDBOnmTrM5wMXSz42NAA",
        "cosmetic_id": 50,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/184304992/detail.aspx",
        "cosmetic_id": 50,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230935-birch-juice-moisturizing-wash-off-pack",
        "cosmetic_id": 51,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-uvlazhnyayushchaya-maska-s-berezovym-sokom-birch-juice-moisturizing-washoff-pack-80-ml-2748549390/?at=VvtzK1N17I1QowOqCnPOv6juV4lBv0HPvKY54SEPvYrl",
        "cosmetic_id": 51,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/550165903/detail.aspx",
        "cosmetic_id": 51,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230930-1025-dokdo-mud-pack",
        "cosmetic_id": 52,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/maska-dlja-litsa-round-lab-glinjanaja-1025-dokdo-mud-pack-100-ml-104243774/?c=710000000",
        "cosmetic_id": 52,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-ochishchayushchaya-maska-dlya-litsa-ot-chernyh-tochek-1025-dokdo-mud-pack-100-ml-1756382352/?at=OgtEXozoJsvJq7Npc0RoERLuKr09P8s0o8m0KiMm0pJo",
        "cosmetic_id": 52,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/740800728/detail.aspx",
        "cosmetic_id": 52,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230955-soybean-cleansing-oil",
        "cosmetic_id": 53,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-soybean-cleansing-oil-gidrofil-noe-maslo-200-ml-145161796/?c=710000000",
        "cosmetic_id": 53,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-pitatelnoe-gidrofilnoe-maslo-s-chernoy-soey-soybean-cleansing-oil-200-ml-2756160297/?at=k2to0Z8Z7sGpVO4NUwvWkv7IBArg0Es7k7Xk7IB7ENyN",
        "cosmetic_id": 53,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/212793976/detail.aspx",
        "cosmetic_id": 53,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230922-1025-dokdo-toner",
        "cosmetic_id": 54,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-toner-1025-dokdo-200-ml-104770477/?c=710000000",
        "cosmetic_id": 54,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/otshelushivayushchiy-tonik-s-morskoy-vodoy-round-lab-1025-dokdo-toner-200-ml-1408095681/?at=83tBMxDxltxM5xJ8tzxy85KuPr8gYBh4xWwyQhw4ADK9",
        "cosmetic_id": 54,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/259939451/detail.aspx",
        "cosmetic_id": 54,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230927-1025-dokdo-cleansing-oil",
        "cosmetic_id": 55,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-1025-dokdo-cleansing-oil-200-ml-gidrofil-noe-maslo-200-ml-144077741/?c=710000000",
        "cosmetic_id": 55,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-gidrofilnoe-maslo-dlya-ochishcheniya-kozhi-litsa-s-morskoy-vodoy-1025-dokdo-cleaning-oil-2939062464/?at=6WtZ9xjxEs6JXjLghKvkBBZFvLnGmS0Nwpnxt8Q3Dr7",
        "cosmetic_id": 55,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/259955672/detail.aspx",
        "cosmetic_id": 55,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230940-mugwort-calming-cream",
        "cosmetic_id": 56,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-krem-ljogkii-uspokaivajuschii-krem-s-polyn-ju-round-lab-mugwort-calming-cream-dlja-litsa-80-ml-136557829/?c=710000000",
        "cosmetic_id": 56,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-legkiy-uspokaivayushchiy-krem-gel-ot-razdrazheniy-i-akne-s-polynyu-mugwort-calming-cream-2135843808/?at=6WtZ9xjxEs6oo2pRCOL6owqiY6OmzlfrXRoQ6SAD12r",
        "cosmetic_id": 56,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/375934170/detail.aspx",
        "cosmetic_id": 56,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000230948-soybean-nourishing-toner",
        "cosmetic_id": 57,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/round-lab-toner-soybean-nourishing-300-ml-105850354/?c=710000000",
        "cosmetic_id": 57,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/round-lab-uvlazhnyayushchiy-i-pitatelnyy-toner-dlya-litsa-s-ekstraktom-soi-soybean-nourishing-2930807893/?at=jYtZJkKk2snV3NlkT8DPRKI3ZQzjAcBw4pJiLKPxoy",
        "cosmetic_id": 57,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.ru/catalog/302965425/detail.aspx",
        "cosmetic_id": 57,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000047562-power-radiance-essence",
        "cosmetic_id": 79,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/toniziruyushchaya-essentsiya-dlya-litsa-okolo-power-radiance-essence-100-ml-1841183807/?at=83tBMxDxltLGlw2DIoMNDgYuEPzm64tV5mM26h8DV99W",
        "cosmetic_id": 79,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.kg/catalog/569311573/detail.aspx",
        "cosmetic_id": 79,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000067046-specialist-firming-concentrate",
        "cosmetic_id": 80,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/okolo-krem-kontsentrat-specialist-firming-concentrate-dlja-litsa-30-ml-135309921/?c=710000000",
        "cosmetic_id": 80,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/multifunktsionalnyy-kontsentrat-dlya-litsa-okolo-specialist-firming-concentrate-30-ml-1602861990/?at=08tYWlPgjcW9jp1ocRQ9AkpSOxZNZlFkMXYDRsLxAZA5",
        "cosmetic_id": 80,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.kg/catalog/659463402/detail.aspx",
        "cosmetic_id": 80,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000066056-glow-revealer-essence",
        "cosmetic_id": 81,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/obnovlyayushchaya-essentsiya-dlya-litsa-okolo-glow-revealer-essence-30-ml-3552409759/?at=57twKONpAc21ZARkuLLOvo2uOzq14WIrBYQ9JhvV4q2Y",
        "cosmetic_id": 81,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.kg/catalog/668343844/detail.aspx",
        "cosmetic_id": 81,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000106609-s-lepestkami-vasil-ka-minimalist-dream-oil",
        "cosmetic_id": 82,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/okolo-maslo-minimalist-dream-oil-dlja-litsa-30-ml-135288757/?c=710000000",
        "cosmetic_id": 82,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/pitatelnoe-maslo-dlya-litsa-okolo-minimalist-dream-oil-30-ml-3068787175/?at=28t0GAyZ7UQ8gEYDt8MDErnIY5KYLySlN6BOBCzwk4EX",
        "cosmetic_id": 82,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.kg/catalog/701951667/detail.aspx",
        "cosmetic_id": 82,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000043632-biome-matte-hydrator",
        "cosmetic_id": 83,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/okolo-fljuid-biome-matte-hydrator-dlja-litsa-50-g-118410429/",
        "cosmetic_id": 83,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/matiruyushchiy-i-uvlazhnyayushchiy-flyuid-dlya-litsa-okolo-biome-matte-hydrator-50-ml-2366424743/?at=NOtwx130VclBXxQnIRP6ABWH20x2oghrLEEJns3Y1ZDB",
        "cosmetic_id": 83,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000043627-salvation-night-balm",
        "cosmetic_id": 84,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/nochnoy-sos-balzam-dlya-litsa-okolo-salvation-night-balm-50-ml-2366423742/?at=Y7tjZPlLks0ARwvghXmR2YMcNWZmDwt8Vn9qWu7QEwj2",
        "cosmetic_id": 84,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000106611-environmental-shield-mist",
        "cosmetic_id": 85,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.kg/catalog/659174498/detail.aspx",
        "cosmetic_id": 85,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/okolo-sprei-sprei-dlja-litsa-environmental-shield-mist-35-ml-131708869/?c=710000000",
        "cosmetic_id": 85,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000141188-papaya-peel-powder",
        "cosmetic_id": 86,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/okolo-papaya-peel-enzimnaja-pudra-20-ml-118410417/?c=710000000",
        "cosmetic_id": 86,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/piling-pudra-dlya-umyvaniya-okolo-papaya-peel-powder-20-ml-1592867281/?at=x6tP0Kv1mTPO32r8fykVVoxUAwp93Ps7ElY43CRAQ67E",
        "cosmetic_id": 86,
    },
    {
        "shop_name": "Wildberries",
        "link": "https://www.wildberries.kg/catalog/287972118/detail.aspx",
        "cosmetic_id": 86,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000106606-s-ekstraktom-gribov-rejsi-reishi-bubble-wash",
        "cosmetic_id": 87,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/okolo-reishi-bubble-wash-penka-100-ml-118410416/?c=710000000",
        "cosmetic_id": 87,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/ochishchayushchaya-penka-dlya-litsa-okolo-reishi-bubble-wash-100-ml-1841187331/?at=Y7tjZPlLks131lGmtj6n560cw2EZ7PCARm3p8ilQqlN3",
        "cosmetic_id": 87,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000383497-pro-collagen",
        "cosmetic_id": 88,
    },
    {
        "shop_name": "L'etoile",
        "link": "https://www.letoile.kz/product/elemis-zashchitnyi-flyuid-dlya-litsa-pro-kollagen-spf-50/171100302?utm_referrer=https%3A%2F%2Fwww.google.com%2F",
        "cosmetic_id": 88,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/elemis-zashchitnyy-flyuid-pro-kollagen-spf-50-40-ml-2005827717/?at=x6tP0Kv1mTwjqB7gfoZYwR8c20xWwVfxjPQg1HGEOLB9",
        "cosmetic_id": 88,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000148371-pro-collagen-vitality",
        "cosmetic_id": 89,
    },
    {
        "shop_name": "L'etoile",
        "link": "https://www.letoile.kz/product/elemis-krem-dlya-vek-pro-kollagen-pro-collagen-vitality-eye-cream/173802365",
        "cosmetic_id": 89,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/pro-collagen-vitality-eye-cream-antivozrastnoy-lifting-krem-dlya-vek-s-morskimi-vodoroslyami-15-ml-2531203990/?at=x6tP0Kv1mTA9nlyMTDp3VrJhngLj8WHqnEkL8SKOgX9g",
        "cosmetic_id": 89,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000010297-morskie-vodorosli-pro-kollagen",
        "cosmetic_id": 90,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000011094-pro-collagen-rose-cleansing-balm",
        "cosmetic_id": 91,
    },
    {
        "shop_name": "Mon Amie",
        "link": "https://www.monamie.kz/catalog/ukhod_za_kozhey/ukhod_za_litsom_1/ochishchenie/elemis_pro_collagen_rose_cleansing_balm_repack_balzam_dlya_umyvaniya_id401741/",
        "cosmetic_id": 91,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/elemis-pro-collagen-rose-cleansing-balm-repack-bal-zam-100-ml-134714977/",
        "cosmetic_id": 91,
    },
    {
        "shop_name": "L'etoile",
        "link": "https://www.letoile.kz/product/elemis-balzam-dlya-umyvaniya-roza-pro-kollagen/140700243",
        "cosmetic_id": 91,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000116782-chamomile-ph-balanced-lotion",
        "cosmetic_id": 92,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beplain-los-on-chamomile-ph-balanced-soothe-moisturize-150-ml-112877062/",
        "cosmetic_id": 92,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/loson-s-romashkoy-beplain-chamomile-ph-balanced-lotion-1-sht-865729528/?oos_search=false",
        "cosmetic_id": 92,
    },
    {
        "shop_name": "Golden Apple",
        "link": "https://goldapple.kz/19000171552-sunmuse-mineral-sunscreen",
        "cosmetic_id": 93,
    },
    {
        "shop_name": "Kaspi",
        "link": "https://kaspi.kz/shop/p/beplain-krem-sunmuse-mineral-sunscreen-spf50-dlja-litsa-dlja-zony-dekol-te-50-ml-114332976/",
        "cosmetic_id": 93,
    },
    {
        "shop_name": "Ozon",
        "link": "https://ozon.kz/product/mineralnyy-solntsezashchitnyy-krem-dlya-litsa-beplain-sunmuse-mineral-sunscreen-spf-50-pa-1608714289/?at=qQtJrGN8LcXVWPvKfo6X5mzsNpBRlNfXKOA77cRVnBXK",
        "cosmetic_id": 93,
    },
]

where_to_buy_table = table(
    "where_to_buy",
    column("shop_id", sa.Integer),
    column("shop_name", sa.String),
    column("link", sa.String),
    column("cosmetic_id", sa.Integer),
)


def upgrade() -> None:
    op.bulk_insert(where_to_buy_table, SHOPS_DATA)


def downgrade() -> None:
    shop_ids = [item["shop_id"] for item in SHOPS_DATA]
    op.execute(
        where_to_buy_table.delete().where(where_to_buy_table.c.shop_id.in_(shop_ids))
    )
