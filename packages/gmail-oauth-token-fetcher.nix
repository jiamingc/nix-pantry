{ writers, python3Packages }:

writers.writePython3Bin "gmail-oauth-token-fetcher"
  {
    libraries = with python3Packages; [
      google-auth
      google-auth-oauthlib
      secretstorage
    ];
    flakeIgnore = [ "E501" ];
  }
  ''
    import json
    import os
    import sys
    from contextlib import closing
    from pathlib import Path

    import secretstorage
    from google.auth.transport.requests import Request
    from google.oauth2.credentials import Credentials
    from google_auth_oauthlib.flow import InstalledAppFlow

    config_home = Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")
    CLIENT_SECRETS_FILE = config_home / "gmail-oauth-token-fetcher/client_secret.json"
    SCOPES = ["https://mail.google.com/"]


    def keyring_attrs(email: str) -> dict[str, str]:
        return {"application": "gmail-oauth-token-fetcher", "field": "tokens", "account": email}


    def authorize(email: str) -> Credentials:
        flow = InstalledAppFlow.from_client_secrets_file(str(CLIENT_SECRETS_FILE), SCOPES)
        return flow.run_local_server(port=0, login_hint=email, open_browser=True, authorization_prompt_message="")


    def load_credentials_from_keyring(email: str) -> Credentials | None:
        with closing(secretstorage.dbus_init()) as dbus:
            keyring = secretstorage.get_collection_by_alias(dbus, "default")
            try:
                item = next(keyring.search_items(keyring_attrs(email)))
            except StopIteration:
                return None
            stored = item.get_secret().decode()

        creds = Credentials.from_authorized_user_info(json.loads(stored), SCOPES)
        if not creds.valid:
            creds.refresh(Request())
        return creds


    def save_credentials_to_keyring(email: str, creds: Credentials) -> None:
        with closing(secretstorage.dbus_init()) as dbus:
            keyring = secretstorage.get_collection_by_alias(dbus, "default")
            keyring.create_item(
                label=f"Gmail OAuth tokens for {email}",
                attributes=keyring_attrs(email),
                secret=creds.to_json().encode(),
                replace=True,
            )


    if __name__ == "__main__":
        if len(sys.argv) != 2:
            sys.exit("Usage: gmail-oauth-token-fetcher <email>")
        email = sys.argv[1]

        creds = load_credentials_from_keyring(email) or authorize(email)
        print(creds.token)
        save_credentials_to_keyring(email, creds)
  ''
