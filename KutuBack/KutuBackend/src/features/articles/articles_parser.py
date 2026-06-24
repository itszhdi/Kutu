import time
import random
import asyncio
import logging
import re
from datetime import datetime
from typing import List, Optional
import uuid
import aiohttp

from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.support.ui import WebDriverWait
from webdriver_manager.chrome import ChromeDriverManager

from sqlalchemy import select

from src.core.config import settings
from src.database.core import AsyncSessionLocal
from src.entities import Article

logger = logging.getLogger(__name__)
UPLOAD_DIR = settings.article_dir

EN_MONTHS = {
    "january": 1,
    "february": 2,
    "march": 3,
    "april": 4,
    "may": 5,
    "june": 6,
    "july": 7,
    "august": 8,
    "september": 9,
    "october": 10,
    "november": 11,
    "december": 12,
    "jan": 1,
    "feb": 2,
    "mar": 3,
    "apr": 4,
    "jun": 6,
    "jul": 7,
    "aug": 8,
    "sep": 9,
    "oct": 10,
    "nov": 11,
    "dec": 12,
}


class MostSkincareScraper:
    def __init__(self):
        options = Options()
        options.add_argument("--no-sandbox")
        options.add_argument("--disable-dev-shm-usage")
        options.add_argument("--headless")
        options.add_argument("--disable-blink-features=AutomationControlled")
        options.add_argument("--window-size=1920,1080")
        options.add_argument(
            "user-agent=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36"
        )

        self.driver = webdriver.Chrome(
            service=Service(ChromeDriverManager().install()), options=options
        )
        self.wait = WebDriverWait(self.driver, 10)
        self.base_url = "https://www.mostskincare.com/en/skin-magazine/"

    def close(self):
        try:
            self.driver.quit()
        except Exception:
            pass

    def _parse_english_date(self, date_str: str) -> Optional[datetime]:
        if not date_str:
            return None
        date_str = date_str.lower().strip().replace(",", "").replace(".", " ")
        try:
            match = re.search(r"(\d{1,2})\s+(\d{1,2})\s+(\d{4})", date_str)
            if match:
                day, month, year = map(int, match.groups())
                return datetime(year, month, day)
        except:
            pass
        try:
            parts = date_str.split()
            year = int([p for p in parts if p.isdigit() and len(p) == 4][0])
            day = int([p for p in parts if p.isdigit() and len(p) <= 2][0])
            month = None
            for part in parts:
                if part in EN_MONTHS:
                    month = EN_MONTHS[part]
                    break
            if month:
                return datetime(year, month, day)
        except:
            pass
        return datetime.now()

    def get_article_links(self) -> List[str]:
        """Собирает ссылки на статьи с жесткой фильтрацией"""
        links = []
        try:
            logger.info(f"Navigating to blog listing: {self.base_url}")
            self.driver.get(self.base_url)
            time.sleep(5)

            last_height = self.driver.execute_script(
                "return document.body.scrollHeight"
            )
            for _ in range(3):
                self.driver.execute_script(
                    "window.scrollTo(0, document.body.scrollHeight);"
                )
                time.sleep(3)
                new_height = self.driver.execute_script(
                    "return document.body.scrollHeight"
                )
                if new_height == last_height:
                    break
                last_height = new_height

            selectors = [
                "h3.elementor-post__title a",
                ".entry-title a",
                "article a",
                ".blog-post a",
            ]

            elements = []
            for sel in selectors:
                elements = self.driver.find_elements(By.CSS_SELECTOR, sel)
                if elements:
                    logger.info(f"Found elements using selector: {sel}")
                    break

            if not elements:
                elements = self.driver.find_elements(By.TAG_NAME, "a")

            for el in elements:
                url = el.get_attribute("href")

                if not url:
                    continue

                url = url.strip()

                if "mostskincare.com" not in url:
                    continue

                if url == self.base_url or url == self.base_url.rstrip("/"):
                    continue

                forbidden_words = [
                    "/category/",
                    "/tag/",
                    "/page/",
                    "/author/",
                    "facebook.com",
                    "twitter.com",
                    "linkedin.com",
                    "pinterest.com",
                    "wp-admin",
                    "wp-login",
                    "#",
                ]
                if any(bad in url for bad in forbidden_words):
                    continue

                if len(url) < 40:
                    continue

                if url not in links:
                    links.append(url)

            logger.info(f"Found {len(links)} unique article links: {links}")
        except Exception as e:
            logger.error(f"Error getting article links: {e}")

        return links

    def parse_article_details(self, url: str) -> Optional[dict]:
        logger.info(f"Scraping article: {url}")
        try:
            self.driver.get(url)
            time.sleep(random.uniform(2, 4))

            if (
                "login" in self.driver.current_url
                or "wp-login" in self.driver.current_url
            ):
                logger.warning("Hit login page, skipping.")
                return None

            title = "No Title"
            try:
                title = self.driver.find_element(By.TAG_NAME, "h1").text.strip()
            except:
                pass

            if title.lower() in ["log in", "sign in", "войти", "welcome back"]:
                return None

            article_text = ""
            try:
                content_selectors = [
                    "div.elementor-widget-theme-post-content",
                    "div.entry-content",
                    "article",
                    "main",
                ]
                paragraphs = []
                for selector in content_selectors:
                    paragraphs = self.driver.find_elements(
                        By.CSS_SELECTOR, f"{selector} p"
                    )
                    if paragraphs and len(paragraphs) > 1:
                        break

                if not paragraphs:
                    paragraphs = self.driver.find_elements(By.TAG_NAME, "p")

                text_parts = [
                    p.text.strip() for p in paragraphs if len(p.text.strip()) > 30
                ]
                article_text = "\n\n".join(text_parts)
            except:
                pass

            if not article_text:
                logger.warning(f"No text found for {url}")
                return None

            article_date = datetime.now()
            try:
                date_elem = None
                date_selectors = [
                    "span.elementor-icon-list-text.elementor-post-info__item--type-date",
                    ".posted-on time",
                    ".date",
                    "time",
                ]
                for selector in date_selectors:
                    try:
                        date_elem = self.driver.find_element(By.CSS_SELECTOR, selector)
                        if date_elem:
                            break
                    except:
                        continue
                if date_elem:
                    article_date = self._parse_english_date(date_elem.text)
            except:
                pass

            photos = {"images": []}
            try:
                content_area = None
                try:
                    content_area = self.driver.find_element(
                        By.CSS_SELECTOR, "div.elementor-widget-theme-post-content"
                    )
                except:
                    try:
                        content_area = self.driver.find_element(By.CSS_SELECTOR, "main")
                    except:
                        content_area = self.driver.find_element(By.TAG_NAME, "body")

                imgs = content_area.find_elements(By.TAG_NAME, "img")
                img_urls = []
                for img in imgs:
                    src = img.get_attribute("src")
                    if src and "http" in src:
                        # Фильтры мусора
                        if any(
                            x in src.lower()
                            for x in [
                                ".svg",
                                "logo",
                                "icon",
                                "avatar",
                                "gravatar",
                                "facebook",
                                "twitter",
                            ]
                        ):
                            continue
                        if src not in img_urls:
                            img_urls.append(src)
                photos["images"] = img_urls[:5]
            except:
                pass

            return {
                "article_name": title,
                "article_text": article_text,
                "article_date": article_date,
                "photos": photos,
            }

        except Exception as e:
            logger.error(f"Error parsing article {url}: {e}")
            return None


async def download_image(session: aiohttp.ClientSession, url: str) -> Optional[str]:
    try:
        async with session.get(url) as resp:
            if resp.status == 200:
                extension = url.split(".")[-1].split("?")[0]
                if len(extension) > 4 or "/" in extension:
                    extension = "jpg"
                filename = f"{uuid.uuid4()}.{extension}"
                file_path = UPLOAD_DIR / filename
                content = await resp.read()
                with open(file_path, "wb") as f:
                    f.write(content)
                return f"/static/article_uploads/{filename}"
    except Exception as e:
        logger.error(f"Error downloading image {url}: {e}")
        return None
    return None


async def run_article_scraping():
    logger.info("Starting MOST SKINCARE scraping with image download...")
    scraper = None
    try:
        scraper = await asyncio.to_thread(MostSkincareScraper)
        links = await asyncio.to_thread(scraper.get_article_links)

        if not links:
            logger.info("No articles found.")
            return

        async with aiohttp.ClientSession() as img_session:
            async with AsyncSessionLocal() as session:
                for url in links:
                    data = await asyncio.to_thread(scraper.parse_article_details, url)

                    if not data:
                        continue

                    async with session.begin():
                        stmt = select(Article).where(
                            Article.article_name == data["article_name"]
                        )
                        existing = await session.execute(stmt)

                        if existing.scalar_one_or_none():
                            logger.info(
                                f"Article already exists: {data['article_name']}"
                            )
                            continue

                        external_images = data["photos"].get("images", [])
                        local_images = []

                        for img_url in external_images:
                            local_path = await download_image(img_session, img_url)
                            if local_path:
                                local_images.append(local_path)

                        data["photos"]["images"] = local_images

                        new_article = Article(
                            article_name=data["article_name"],
                            article_text=data["article_text"],
                            article_name_en=data["article_name"],
                            article_text_en=data["article_text"],
                            article_name_kk=None,
                            article_text_kk=None,
                            article_date=data["article_date"],
                            photos=data["photos"],
                        )
                        session.add(new_article)
                        logger.info(
                            f"Saved new article and {len(local_images)} images: {data['article_name']}"
                        )

                    await asyncio.sleep(random.uniform(2, 5))

    except Exception as e:
        logger.error(f"Critical Article Scraper Error: {e}")
    finally:
        if scraper:
            await asyncio.to_thread(scraper.close)
        logger.info("Article scraping task finished.")
