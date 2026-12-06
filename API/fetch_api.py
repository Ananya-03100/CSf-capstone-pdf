import json
import urllib.request
import urllib.error

API_URL = "https://jsonplaceholder.typicode.com/posts/1"
OUTPUT_PATH = "API/api_response.json"


def fetch_api_data(url: str, output_file: str) -> None:
    try:
        request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(request, timeout=10) as response:
            payload = json.loads(response.read().decode("utf-8"))

        with open(output_file, "w", encoding="utf-8") as file:
            json.dump(payload, file, indent=2)

        print(f"Fetched status OK from {url} and saved response to {output_file}")
    except urllib.error.URLError as err:
        print(f"API connection failed: {err}")
    except json.JSONDecodeError as err:
        print(f"Invalid JSON payload: {err}")


if __name__ == "__main__":
    fetch_api_data(API_URL, OUTPUT_PATH)
