import requests
from urllib.parse import urlsplit, SplitResult
from ipaddress import ip_address
import re


def is_ip_address(hostname: str) -> bool:
    try:
        ip_address(hostname)
        return True
    except ValueError:
        return False


DETECT_CAPTIVE_PORTAL_URL = "http://nmcheck.gnome.org/check_network_status.txt"

response = requests.head(DETECT_CAPTIVE_PORTAL_URL)
if response.status_code == 200:
    # Not behind captive portal
    exit(0)

captive_portal_url = response.headers.get("Location")
if not captive_portal_url:
    # Captive portal detection failed
    exit(1)

captive_portal_url_split = urlsplit(captive_portal_url)

if (
    is_ip_address(captive_portal_url_split.hostname)
    and captive_portal_url_split.port == 9997
    and captive_portal_url_split.path == "/user/guest_tou.asp"
):
    # Mountain View
    accept_tou_url = SplitResult(
        captive_portal_url_split.scheme,
        captive_portal_url_split.netloc,
        "/forms/guest_toued",
        "",
        "",
    ).geturl()

    requests.post(accept_tou_url, data={"terms": 1})
elif captive_portal_url_split.netloc == "guest.scu.edu":
    # SCU
    requests.post(
        "https://guest.scu.edu/cgi-bin/login", data={"accept_aup": "accept_aup"}
    )
elif captive_portal_url_split.netloc == "caltrain.passengerwifi.com":
    # Caltrain
    response = requests.get(captive_portal_url)
    match = re.search(
        r'<input type="hidden" name="_token" value="(?P<token>[^"]+)', response.text
    )

    if not match:
        exit(1)
    token = match["token"]

    response = requests.post(
        "https://caltrain.passengerwifi.com/en/authentication",
        cookies=response.cookies,
        data={
            "_token": token,
            "terms": 1,
        },
    )
elif captive_portal_url_split.netloc == "na.network-auth.com":
    # Cisco Meraki
    response = requests.get(captive_portal_url)
    grant_url = SplitResult(
        captive_portal_url_split.scheme,
        captive_portal_url_split.netloc,
        captive_portal_url_split.path + "grant",
        "",
        "",
    ).geturl()

    requests.get(grant_url, cookies=response.cookies)
else:
    # Unknown Captive Portal
    exit(1)
