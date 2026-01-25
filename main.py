import logging
from typing import List, Optional
from playwright.sync_api import sync_playwright, Page
from dataclasses import dataclass, asdict
import pandas as pd
import argparse
import platform
import time
import os
import random

@dataclass
class Place:
    name: str = ""
    address: str = ""
    website: str = ""
    phone_number: str = ""
    reviews_count: Optional[int] = None
    reviews_average: Optional[float] = None
    store_shopping: str = "No"
    in_store_pickup: str = "No"
    store_delivery: str = "No"
    place_type: str = ""
    opens_at: str = ""
    introduction: str = ""

def setup_logging():
    logging.basicConfig(
        level=logging.INFO,
        format='%(asctime)s - %(levelname)s - %(message)s',
    )

def extract_text(page: Page, xpath: str) -> str:
    try:
        if page.locator(xpath).count() > 0:
            return page.locator(xpath).inner_text()
    except Exception as e:
        logging.warning(f"Failed to extract text for xpath {xpath}: {e}")
    return ""

def extract_place(page: Page) -> Place:
    # XPaths
    name_xpath = '//div[@class="TIHn2 "]//h1[@class="DUwDvf lfPIob"]'
    address_xpath = '//button[@data-item-id="address"]//div[contains(@class, "fontBodyMedium")]'
    website_xpath = '//a[@data-item-id="authority"]//div[contains(@class, "fontBodyMedium")]'
    phone_number_xpath = '//button[contains(@data-item-id, "phone:tel:")]//div[contains(@class, "fontBodyMedium")]'
    reviews_count_xpath = '//div[@class="TIHn2 "]//div[@class="fontBodyMedium dmRWX"]//div//span//span//span[@aria-label]'
    reviews_average_xpath = '//div[@class="TIHn2 "]//div[@class="fontBodyMedium dmRWX"]//div//span[@aria-hidden]'
    info1 = '//div[@class="LTs0Rc"][1]'
    info2 = '//div[@class="LTs0Rc"][2]'
    info3 = '//div[@class="LTs0Rc"][3]'
    opens_at_xpath = '//button[contains(@data-item-id, "oh")]//div[contains(@class, "fontBodyMedium")]'
    opens_at_xpath2 = '//div[@class="MkV9"]//span[@class="ZDu9vd"]//span[2]'
    place_type_xpath = '//div[@class="LBgpqf"]//button[@class="DkEaL "]'
    intro_xpath = '//div[@class="WeS02d fontBodyMedium"]//div[@class="PYvSYb "]'

    place = Place()
    place.name = extract_text(page, name_xpath)
    place.address = extract_text(page, address_xpath)
    place.website = extract_text(page, website_xpath)
    place.phone_number = extract_text(page, phone_number_xpath)
    place.place_type = extract_text(page, place_type_xpath)
    place.introduction = extract_text(page, intro_xpath) or "None Found"

    # Reviews Count
    reviews_count_raw = extract_text(page, reviews_count_xpath)
    if reviews_count_raw:
        try:
            temp = reviews_count_raw.replace('\xa0', '').replace('(','').replace(')','').replace(',','')
            place.reviews_count = int(temp)
        except Exception as e:
            logging.warning(f"Failed to parse reviews count: {e}")
    # Reviews Average
    reviews_avg_raw = extract_text(page, reviews_average_xpath)
    if reviews_avg_raw:
        try:
            temp = reviews_avg_raw.replace(' ','').replace(',','.')
            place.reviews_average = float(temp)
        except Exception as e:
            logging.warning(f"Failed to parse reviews average: {e}")
    # Store Info
    for idx, info_xpath in enumerate([info1, info2, info3]):
        info_raw = extract_text(page, info_xpath)
        if info_raw:
            temp = info_raw.split('·')
            if len(temp) > 1:
                check = temp[1].replace("\n", "").lower()
                if 'shop' in check:
                    place.store_shopping = "Yes"
                if 'pickup' in check:
                    place.in_store_pickup = "Yes"
                if 'delivery' in check:
                    place.store_delivery = "Yes"
    # Opens At
    opens_at_raw = extract_text(page, opens_at_xpath)
    if opens_at_raw:
        opens = opens_at_raw.split('⋅')
        if len(opens) > 1:
            place.opens_at = opens[1].replace("\u202f","")
        else:
            place.opens_at = opens_at_raw.replace("\u202f","")
    else:
        opens_at2_raw = extract_text(page, opens_at_xpath2)
        if opens_at2_raw:
            opens = opens_at2_raw.split('⋅')
            if len(opens) > 1:
                place.opens_at = opens[1].replace("\u202f","")
            else:
                place.opens_at = opens_at2_raw.replace("\u202f","")
    return place

def scrape_places(search_for: str, total: int) -> List[Place]:
    setup_logging()
    places: List[Place] = []
    with sync_playwright() as p:
        # Configure browser with more stable options
        browser_args = [
            '--no-sandbox',
            '--disable-dev-shm-usage',
            '--disable-blink-features=AutomationControlled',
            '--disable-web-security',
            '--disable-features=VizDisplayCompositor'
        ]
        
        if platform.system() == "Windows":
            browser_path = r"C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe"
            # Try to use Chrome if available, otherwise use Chromium
            if os.path.exists(browser_path):
                logging.info(f"Using Chrome: {browser_path}")
                browser = p.chromium.launch(
                    executable_path=browser_path,
                    headless=False,
                    args=browser_args
                )
            else:
                logging.info("Chrome not found, using Playwright Chromium")
                browser = p.chromium.launch(
                    headless=False,
                    args=browser_args
                )
        else:
            browser = p.chromium.launch(
                headless=False,
                args=browser_args
            )
        
        page = browser.new_page()
        
        # Set longer timeouts
        page.set_default_timeout(30000)  # 30 seconds default timeout
        
        try:
            # Navigate to Google Maps
            logging.info("=" * 60)
            logging.info("STEP 1: Navigating to Google Maps...")
            page.goto("https://www.google.com/maps", timeout=60000)
            logging.info("✓ Google Maps loaded successfully")

            # Take screenshot for debugging
            page.screenshot(path="debug_step1_loaded.png")
            logging.info("Screenshot saved: debug_step1_loaded.png")

            # Try to dismiss cookie consent banner if it appears
            logging.info("STEP 2: Looking for cookie consent banner...")
            try:
                # Wait briefly for cookie banner
                page.wait_for_timeout(2000)
                consent_button = page.locator('button:has-text("Accept all"), button:has-text("Reject all"), button:has-text("I agree"), button:has-text("Accetta tutto")')
                button_count = consent_button.count()
                logging.info(f"Found {button_count} consent buttons")

                if button_count > 0:
                    logging.info("Clicking cookie consent button...")
                    consent_button.first.click()
                    page.wait_for_timeout(1000)
                    logging.info("✓ Cookie consent dismissed")
                    page.screenshot(path="debug_step2_consent.png")
                else:
                    logging.info("No cookie consent found, continuing...")
            except Exception as e:
                logging.warning(f"Cookie banner handling: {e}")

            # Wait for the search box to be fully loaded and visible
            logging.info("STEP 3: Waiting for search box...")
            try:
                # First, wait for page to be stable
                page.wait_for_load_state('networkidle', timeout=15000)
                page.wait_for_timeout(3000)

                # Take screenshot to see what's actually on the page
                page.screenshot(path="debug_step3_before_search.png")
                logging.info("Screenshot of page before searching for search box: debug_step3_before_search.png")

                # Try to find search box with JavaScript first
                logging.info("Trying to find search box with JavaScript...")
                search_box_exists = page.evaluate("""
                    () => {
                        const box = document.getElementById('searchboxinput');
                        if (box) {
                            return {found: true, visible: box.offsetParent !== null};
                        }
                        return {found: false, visible: false};
                    }
                """)
                logging.info(f"JavaScript search: {search_box_exists}")

                # Try multiple selectors
                selectors = [
                    '#searchboxinput',
                    'input[id="searchboxinput"]',
                    'input[name="q"]',
                    'input[aria-label*="Search"]',
                    'input[placeholder*="Search"]',
                    '//input[@id="searchboxinput"]',
                    '//input[@aria-label="Search Google Maps"]',
                    '//input[contains(@class, "searchboxinput")]',
                    'div[role="search"] input',
                    '[data-tooltip="Search Google Maps"]'
                ]

                search_box = None
                for selector in selectors:
                    logging.info(f"Trying selector: {selector}")
                    try:
                        # Wait for selector with longer timeout
                        page.wait_for_selector(selector, timeout=3000, state='attached')
                        search_box = page.locator(selector).first

                        if search_box.count() > 0:
                            # Check if it's visible
                            is_visible = search_box.is_visible()
                            logging.info(f"Found element with {selector}, visible: {is_visible}")

                            if is_visible:
                                logging.info(f"✓ Found VISIBLE search box with selector: {selector}")
                                break
                            else:
                                logging.info(f"Element found but not visible, trying next selector...")
                                search_box = None
                    except Exception as e:
                        logging.warning(f"Selector {selector} failed: {e}")
                        continue

                if not search_box or search_box.count() == 0:
                    logging.error("ERROR: Search box not found with any selector!")
                    page.screenshot(path="debug_error_no_searchbox.png")

                    # Try one more time with JavaScript to click on search
                    logging.info("Last attempt: Using JavaScript to focus search...")
                    try:
                        page.evaluate("""
                            () => {
                                const searchBox = document.getElementById('searchboxinput');
                                if (searchBox) {
                                    searchBox.focus();
                                    searchBox.click();
                                    return true;
                                }
                                return false;
                            }
                        """)
                        page.wait_for_timeout(1000)
                        search_box = page.locator('#searchboxinput')

                        if search_box.count() > 0:
                            logging.info("JavaScript focus succeeded!")
                        else:
                            raise Exception("Search box not found even with JavaScript!")
                    except:
                        raise Exception("Search box not found!")

                page.wait_for_timeout(1000)
                page.screenshot(path="debug_step3_searchbox_found.png")
                logging.info("✓ Search box is ready")

            except Exception as e:
                logging.error(f"FATAL ERROR in step 3: {e}")
                page.screenshot(path="debug_fatal_step3.png")

                # Print page HTML to log for debugging
                try:
                    html = page.content()
                    with open("debug_page_html.html", "w", encoding="utf-8") as f:
                        f.write(html)
                    logging.error("Page HTML saved to debug_page_html.html for inspection")
                except:
                    pass

                raise

            # Click on the search box to focus it
            logging.info("STEP 4: Clicking search box to focus...")
            try:
                search_box.click()
                page.wait_for_timeout(500)
                logging.info("✓ Search box clicked and focused")
                page.screenshot(path="debug_step4_clicked.png")
            except Exception as e:
                logging.error(f"ERROR clicking search box: {e}")
                page.screenshot(path="debug_error_click.png")
                raise

            # Type the search query
            logging.info(f"STEP 5: Typing search query: '{search_for}'")
            try:
                # METHOD 1: Try keyboard typing (simulates real user typing)
                logging.info("Method 1: Keyboard typing character by character...")
                search_box.click()
                page.wait_for_timeout(500)

                # Type each character with delay
                page.keyboard.type(search_for, delay=50)
                page.wait_for_timeout(1000)

                # Verify text was entered
                input_value = search_box.input_value()
                logging.info(f"After Method 1: '{input_value}'")

                # If still empty, try METHOD 2
                if not input_value or len(input_value) == 0:
                    logging.warning("Method 1 failed, trying Method 2: Direct value injection...")

                    # Use JavaScript to directly set the value
                    page.evaluate(f"""
                        const searchBox = document.getElementById('searchboxinput');
                        if (searchBox) {{
                            searchBox.value = '{search_for}';
                            searchBox.dispatchEvent(new Event('input', {{ bubbles: true }}));
                            searchBox.dispatchEvent(new Event('change', {{ bubbles: true }}));
                        }}
                    """)
                    page.wait_for_timeout(500)

                    input_value = search_box.input_value()
                    logging.info(f"After Method 2: '{input_value}'")

                # If STILL empty, try METHOD 3
                if not input_value or len(input_value) == 0:
                    logging.warning("Method 2 failed, trying Method 3: Focus + type...")

                    # Force focus with JavaScript
                    page.evaluate("""
                        const searchBox = document.getElementById('searchboxinput');
                        if (searchBox) {
                            searchBox.focus();
                        }
                    """)
                    page.wait_for_timeout(300)

                    # Triple click to select all (if any text)
                    search_box.click(click_count=3)
                    page.wait_for_timeout(200)

                    # Type again
                    page.keyboard.type(search_for, delay=80)
                    page.wait_for_timeout(1000)

                    input_value = search_box.input_value()
                    logging.info(f"After Method 3: '{input_value}'")

                # Final verification
                page.screenshot(path="debug_step5_text_entered.png")

                if input_value and len(input_value) > 0:
                    logging.info(f"✓ SUCCESS! Text in search box: '{input_value}'")
                else:
                    logging.error(f"✗ FAILED! Search box is still empty!")
                    logging.error("This is a critical error - cannot continue without search query")
                    page.screenshot(path="debug_critical_empty_searchbox.png")
                    raise Exception(f"Failed to type search query '{search_for}' into search box")

            except Exception as e:
                logging.error(f"ERROR typing search query: {e}")
                page.screenshot(path="debug_error_typing.png")
                raise

            # Press Enter to search
            logging.info("STEP 6: Pressing Enter to search...")
            try:
                page.keyboard.press("Enter")
                logging.info("✓ Enter pressed, waiting for results...")
                page.wait_for_timeout(3000)
                page.screenshot(path="debug_step6_search_submitted.png")
            except Exception as e:
                logging.error(f"ERROR pressing Enter: {e}")
                page.screenshot(path="debug_error_enter.png")
                raise

            # Wait for results to appear
            logging.info("STEP 7: Waiting for search results...")
            try:
                page.wait_for_selector('//a[contains(@href, "https://www.google.com/maps/place")]', timeout=30000)
                results_count = page.locator('//a[contains(@href, "https://www.google.com/maps/place")]').count()
                logging.info(f"✓ Search results appeared! Found {results_count} initial results")
                page.screenshot(path="debug_step7_results.png")
            except Exception as e:
                logging.error(f"ERROR waiting for results: {e}")
                page.screenshot(path="debug_error_no_results.png")
                # Don't raise here, continue anyway
                logging.warning("Continuing despite results timeout...")

            logging.info("=" * 60)
            logging.info("Search process completed, starting scraping...")
            logging.info("=" * 60)
            page.hover('//a[contains(@href, "https://www.google.com/maps/place")]')
            
            previously_counted = 0
            no_change_count = 0
            max_no_change = 8  # Increased from 5 to 8 for more persistent scrolling
            
            # Try to get at least the minimum requested results, but aim higher for buffer
            target_results = max(total * 2, 100)  # Always try to get at least 2x requested or 100, whichever is higher
            
            while True:
                # More aggressive scrolling
                page.mouse.wheel(0, 15000)  # Increased scroll distance
                page.wait_for_timeout(3000)  # Increased wait time for results to load
                page.wait_for_selector('//a[contains(@href, "https://www.google.com/maps/place")]')
                found = page.locator('//a[contains(@href, "https://www.google.com/maps/place")]').count()
                logging.info(f"Currently Found: {found} (Target: {target_results})")
                
                if found >= target_results:
                    logging.info(f"Reached target of {target_results} results")
                    break
                    
                if found == previously_counted:
                    no_change_count += 1
                    logging.info(f"No new results found, attempt {no_change_count}/{max_no_change}")
                    if no_change_count >= max_no_change:
                        logging.info("Reached maximum attempts with no new results")
                        break
                    # Try different scrolling pattern when stuck
                    page.mouse.wheel(0, 20000)
                    page.wait_for_timeout(2000)
                    page.mouse.wheel(0, -5000)  # Scroll back up a bit
                    page.wait_for_timeout(1000)
                else:
                    no_change_count = 0  # Reset counter if we found new results
                    
                previously_counted = found
                
                # Add some randomized scrolling to avoid detection
                random_scroll = random.randint(8000, 12000)
                page.mouse.wheel(0, random_scroll)
                page.wait_for_timeout(random.randint(1000, 2000))
                
            # Get all available listings, but ensure we have enough
            all_listings = page.locator('//a[contains(@href, "https://www.google.com/maps/place")]').all()
            
            # Process ALL available listings to maximize results
            listings = [listing.locator("xpath=..") for listing in all_listings]
            
            logging.info(f"Total Found: {len(listings)}, Processing all to ensure minimum {total} valid results")
            
            for idx, listing in enumerate(listings):
                try:
                    # Add more robust clicking and waiting
                    page.wait_for_timeout(500)  # Small delay before clicking
                    listing.click()
                    
                    # Wait for the place details to load with multiple fallbacks
                    try:
                        page.wait_for_selector('//div[@class="TIHn2 "]//h1[@class="DUwDvf lfPIob"]', timeout=15000)
                    except:
                        # Try alternative selector if first one fails
                        try:
                            page.wait_for_selector('//h1[contains(@class, "DUwDvf")]', timeout=5000)
                        except:
                            logging.warning(f"Could not load details for listing {idx+1}, skipping")
                            continue
                    
                    time.sleep(3)  # Give more time for all details to load
                    place = extract_place(page)
                    if place.name:
                        places.append(place)
                        logging.info(f"Extracted place {len(places)}: {place.name}")
                        # Only stop if we have significantly more than requested to ensure we get enough
                        # Remove the early stopping condition that was causing the issue
                        if len(places) >= total * 1.5:  # Only stop if we have 50% more than requested
                            logging.info(f"Exceeded target significantly: {len(places)} >= {total * 1.5}")
                            break
                    else:
                        logging.warning(f"No name found for listing {idx+1}, skipping.")
                except Exception as e:
                    logging.warning(f"Failed to extract listing {idx+1}: {e}")
                    # Try to recover by waiting and continuing
                    page.wait_for_timeout(1000)
                    continue

        except Exception as e:
            # Catch any unhandled exception in the main try block
            logging.error("=" * 60)
            logging.error("FATAL ERROR OCCURRED!")
            logging.error(f"Error type: {type(e).__name__}")
            logging.error(f"Error message: {str(e)}")
            logging.error("=" * 60)

            # Try to take screenshot if page is still accessible
            try:
                page.screenshot(path="debug_fatal_error.png")
                logging.error("Screenshot saved: debug_fatal_error.png")
            except:
                logging.error("Could not save error screenshot")

            # Re-raise the exception so it gets reported
            raise

        finally:
            logging.info("Closing browser...")
            try:
                browser.close()
                logging.info("Browser closed successfully")
            except Exception as e:
                logging.error(f"Error closing browser: {e}")
    
    logging.info(f"Final result: {len(places)} places extracted")
    return places

def save_places_to_csv(places: List[Place], output_path: str = "result.csv", append: bool = False):
    df = pd.DataFrame([asdict(place) for place in places])
    if not df.empty:
        for column in df.columns:
            if df[column].nunique() == 1:
                df.drop(column, axis=1, inplace=True)
        file_exists = os.path.isfile(output_path)
        mode = "a" if append else "w"
        header = not (append and file_exists)
        df.to_csv(output_path, index=False, mode=mode, header=header)
        logging.info(f"Saved {len(df)} places to {output_path} (append={append})")
    else:
        logging.warning("No data to save. DataFrame is empty.")

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("-s", "--search", type=str, help="Search query for Google Maps")
    parser.add_argument("-t", "--total", type=int, help="Minimum number of results to scrape")
    parser.add_argument("-o", "--output", type=str, default="result.csv", help="Output CSV file path")
    parser.add_argument("--append", action="store_true", help="Append results to the output file instead of overwriting")
    args = parser.parse_args()
    search_for = args.search or "turkish stores in toronto Canada"
    total = args.total or 20  # Increased default minimum
    output_path = args.output
    append = args.append
    places = scrape_places(search_for, total)
    save_places_to_csv(places, output_path, append=append)

if __name__ == "__main__":
    main()
