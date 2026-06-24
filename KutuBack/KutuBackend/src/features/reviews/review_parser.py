import json
import time
import random
import uuid
import logging
from typing import List, Dict
import requests

import undetected_chromedriver as uc
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.common.keys import Keys
from src.core.config import settings

UPLOAD_DIR = settings.review_dir
OUTPUT_JSON = "reviews_dump.json"

logger = logging.getLogger(__name__)

PRODUCTS_TO_SCRAPE = [
    (43, "Christina Antioxidant Cream SPF50"),
    (84, "OKOLO Floral Facial Balm"),
    (1, "ROUND LAB Birch Juice Moisturizing Pad"),
    (2, "ROUND LAB Birch Juice Moisturizing Cleanser"),
    (3, "ROUND LAB Soybean Serum"),
    (4, "ARAVIA PROFESSIONAL Anti-Acne Gel Cleanser"),
    (5, "ARAVIA PROFESSIONAL Glow-C Enzyme Powder"),
    (6, "ARAVIA PROFESSIONAL Sebum Free Toner"),
    (9, "NUNKORO Watermilk Fluid-to-Cream Serum"),
    (10, "Beauty of Joseon Revive Serum Ginseng+Snail Mucin"),
    (11, "Beauty of Joseon Ginseng Cleansing Oil"),
    (17, "Beauty of Joseon Green Plum Refreshing Toner AHA+BHA"),
    (18, "Beauty of Joseon Relief Sun Rice+Probiotics"),
    (21, "NUNKORO Charcoal Rice Cleanser"),
    (46, "Round Lab Mugwort Calming Toner"),
    (50, "Round Lab 1025 Dokdo Sleeping Pack"),
    (53, "Round Lab Soybean Cleansing Oil"),
    (54, "Round Lab 1025 Dokdo Toner"),
    (55, "Round Lab 1025 Dokdo Cleansing Oil"),
    (89, "ELEMIS Pro-Collagen Vitality"),
    (15, "Beauty of Joseon Radiance Cleansing Balm"),
    (16, "Beauty of Joseon Calming Serum Green Tea+Panthenol"),
    (22, "NUNKORO Phyto-power Active Eye Cream"),
    (23, "NUNKORO Trouble Relief Treatment"),
    (24, "NUNKORO Nutriboost 2-in-1 Daily Essence"),
    (25, "NUNKORO Cleancare Micellar Water"),
    (26, "ARAVIA Professional Intensive Moisture Cream"),
    (27, "Christina Illustrious Mask"),
    (28, "Christina Illustrious Cleanser"),
    (29, "Christina Forever Young Moisturizing Facial Wash"),
    (30, "Christina Illustrious Night Eye Cream"),
    (31, "Christina Comodex Soothe & Regulate Mask"),
    (32, "Christina Illustrious Toner"),
    (33, "Christina Nuance Red Clover Tightening Mask"),
    (34, "Christina Forever Young Moisture Fusion Serum"),
    (35, "Christina Hydra Lactic Night Repair"),
    (36, "Christina Hydra Theraskin+Ha Serum"),
    (37, "Christina Bio Phyto Balancing Cream"),
    (38, "Christina Comodex Hydrate & Restore Serum"),
    (39, "Christina Forever Young Purifying Toner"),
    (40, "Christina Bio Phyto Anti Rougeurs Mask"),
    (42, "Christina Forever Young Balancing Toner"),
    (44, "Christina Nuance Protective Day Wear"),
    (45, "Christina Nuance Absolute Immortelle"),
    (49, "Round Lab Birch Juice Moisturizing Toner"),
    (79, "OKOLO Power Radiance Essence"),
    (80, "OKOLO Specialist Firming Concentrate"),
    (81, "OKOLO Glow Revealer Essence"),
    (82, "OKOLO Minimalist Dream Oil"),
    (83, "OKOLO Biome Matte Hydrator"),
    (85, "OKOLO Environmental Shield Mist"),
    (86, "OKOLO Papaya Peel Powder"),
    (87, "OKOLO Reishi Bubble Wash"),
    (88, "ELEMIS Pro-Collagen Sunscreen"),
    (90, "ELEMIS Pro-Collagen Marine Moisture Essence"),
    (93, "BEPLAIN Sunmuse Mineral Sunscreen"),
    (7, "ARAVIA PROFESSIONAL Pore-Balance Toner"),
    (8, "ARAVIA PROFESSIONAL Multi Protection Sun Cream"),
    (12, "Beauty of Joseon Revive Eye Serum Ginseng+Retinal"),
    (13, "Beauty of Joseon Apricot Blossom Peeling Gel"),
    (14, "Beauty of Joseon Ginseng Essence Water"),
    (19, "NUNKORO Aquafill Rehydrating Cream"),
    (20, "NUNKORO Smoothing Eraser Peel Gel"),
    (41, "Christina Glow Light Capture Eye Cream"),
    (47, "Round Lab Soybean Nourishing Cream"),
    (48, "Round Lab Birch Juice Moisturizing Serum"),
    (51, "Round Lab Birch Juice Moisturizing Wash Off Pack"),
    (52, "Round Lab 1025 Dokdo Mud Pack"),
    (56, "Round Lab Mugwort Calming Cream"),
    (57, "Round Lab Soybean Nourishing Toner"),
    (91, "ELEMIS Pro-Collagen Rose Cleansing Balm"),
    (92, "BEPLAIN Chamomile pH-Balanced Lotion"),
]


def download_image_sync(url: str) -> str | None:
    """Скачивает фото синхронно через requests"""
    try:
        clean_url = url

        ext = "jpg"
        if ".png" in clean_url:
            ext = "png"

        filename = f"{uuid.uuid4()}.{ext}"
        filepath = UPLOAD_DIR / filename

        r = requests.get(clean_url, stream=True, timeout=10)
        if r.status_code == 200:
            with open(filepath, "wb") as f:
                for chunk in r.iter_content(1024):
                    f.write(chunk)
            return f"/static/review_uploads/{filename}"
    except Exception as e:
        logger.error(f"Error downloading img {url}: {e}")
    return None


class GoldAppleScraper:
    def __init__(self):
        options = uc.ChromeOptions()
        self.driver = uc.Chrome(options=options)
        self.wait = WebDriverWait(self.driver, 15)

    def close(self):
        self.driver.quit()

    def scrape_product(self, cosmetic_id: int, product_name: str) -> List[Dict]:
        logger.info(f"Processing ID {cosmetic_id}: {product_name}")
        reviews_data = []

        try:
            self.driver.get("https://goldapple.ru/")
            time.sleep(3)
            try:
                search_input = self.wait.until(
                    EC.presence_of_element_located((By.TAG_NAME, "input"))
                )
                search_input.send_keys(product_name)
                search_input.send_keys(Keys.ENTER)
            except:
                self.driver.get(
                    f"https://goldapple.ru/catalogsearch/result?q={product_name}"
                )

            time.sleep(5)
            try:
                first_product = self.driver.find_element(By.CSS_SELECTOR, "article a")
                product_link = first_product.get_attribute("href")
                self.driver.get(product_link)
            except Exception as e:
                logger.warning(f"Product not found: {product_name}")
                return []

            time.sleep(4)
            try:
                reviews_btn = self.driver.find_element(
                    By.XPATH, "//button[contains(., 'Отзывы')]"
                )
                reviews_btn.click()
                time.sleep(3)
            except:
                logger.warning("No reviews tab found or no reviews.")
                return []
            self.driver.execute_script("window.scrollBy(0, 1000);")
            time.sleep(2)
            review_elements = self.driver.find_elements(
                By.XPATH, "//div[contains(@class, 'ReviewCard-module__root')]"
            )

            if not review_elements:
                review_elements = self.driver.find_elements(
                    By.XPATH, "//div[div/*[contains(@class, 'Star')]]"
                )

            logger.info(f"Found {len(review_elements)} reviews (taking max 10)")

            for el in review_elements[:10]:
                try:
                    try:
                        name = el.find_element(
                            By.XPATH, ".//div[contains(@class, 'user')]"
                        ).text.strip()
                    except:
                        name = "GoldApple User"
                    try:
                        stars = el.find_elements(By.CSS_SELECTOR, "svg[fill='#42d22d']")
                        if not stars:
                            stars = el.find_elements(
                                By.CSS_SELECTOR, "svg[fill='currentColor']"
                            )  # Или так
                        mark = len(stars)
                        if mark == 0:
                            mark = 5
                    except:
                        mark = 5
                    try:
                        text = el.find_element(
                            By.XPATH, ".//div[contains(@class, 'text')]"
                        ).text.strip()
                    except:
                        continue
                    try:
                        date_text = el.find_element(By.XPATH, ".//time").text
                    except:
                        pass

                    local_photos = []
                    try:
                        imgs = el.find_elements(By.TAG_NAME, "img")
                        for img in imgs:
                            src = img.get_attribute("src")
                            if src and "http" in src and "avatar" not in src:
                                local_path = download_image_sync(src)
                                if local_path:
                                    local_photos.append(local_path)
                    except:
                        pass

                    reviews_data.append(
                        {
                            "cosmetic_id": cosmetic_id,
                            "username": name,
                            "mark": mark,
                            "review": text,
                            "review_en": text,
                            "review_kk": text,
                            "photos": {"images": local_photos},
                            "review_date": str(time.strftime("%Y-%m-%d %H:%M:%S")),
                        }
                    )

                except Exception as e:
                    continue

        except Exception as e:
            logger.error(f"Error scraping {product_name}: {e}")

        return reviews_data


def main():
    scraper = GoldAppleScraper()
    all_reviews = []

    try:
        for cid, name in PRODUCTS_TO_SCRAPE:
            data = scraper.scrape_product(cid, name)
            all_reviews.extend(data)
            time.sleep(random.uniform(5, 10))

    finally:
        scraper.close()

    with open(OUTPUT_JSON, "w", encoding="utf-8") as f:
        json.dump(all_reviews, f, ensure_ascii=False, indent=2)

    logger.info(f"Done! Saved {len(all_reviews)} reviews to {OUTPUT_JSON}")


if __name__ == "__main__":
    main()
