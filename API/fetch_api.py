"""
fetch_api.py - Fetches a GitHub user profile from the public GitHub API
and saves the JSON response to api_response.json.
Author: Hunar Sindhu (Roll No. 2601010155)
"""
import json
import requests

USERNAME = "hunarsindhu20"
URL = f"https://api.github.com/users/{USERNAME}"

try:
    response = requests.get(URL, timeout=10)
    response.raise_for_status()
except requests.exceptions.RequestException as e:
    print(f"Request failed: {e}")
    raise SystemExit(1)

data = response.json()

with open("api_response.json", "w") as f:
    json.dump(data, f, indent=2)

print(f"Status code : {response.status_code}")
print(f"Username    : {data['login']}")
print(f"Public repos: {data['public_repos']}")
print(f"Followers   : {data['followers']}")
print("Saved full response to api_response.json")
