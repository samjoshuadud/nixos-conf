import email
import email.header
import email.utils
import imaplib
import os
import subprocess
import sys
import time
from pathlib import Path

HOST = "imap.gmail.com"
IDLE_SECONDS = 25 * 60
RETRY_SECONDS = 30
MAX_PER_CHECK = 5
STATE = Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state") / "mailnotify" / "last_uid"


def secret(field):
    result = subprocess.run(
        ["secret-tool", "lookup", "service", "gmail-imap", "field", field],
        capture_output=True,
        text=True,
    )
    value = result.stdout.strip()
    if not value:
        raise RuntimeError(f"missing keyring entry: service gmail-imap field {field}")
    return value


def decode(value):
    return str(email.header.make_header(email.header.decode_header(value or ""))).strip()


def notify(sender, subject):
    name, address = email.utils.parseaddr(sender)
    subprocess.Popen(
        [
            "sh",
            "-c",
            '[ "$(notify-send -a Gmail -i mail-unread -A default=Open "$0" "$1")" = default ] '
            "&& xdg-open https://mail.google.com",
            name or address or "New email",
            subject or "(no subject)",
        ],
        start_new_session=True,
    )


def load():
    try:
        return int(STATE.read_text())
    except (OSError, ValueError):
        return None


def save(uid):
    STATE.parent.mkdir(parents=True, exist_ok=True)
    STATE.write_text(str(uid))


def check(imap, last):
    _, data = imap.uid("search", None, "ALL" if last is None else f"UID {last + 1}:*")
    uids = sorted(int(u) for u in data[0].split())
    if not uids:
        return last
    if last is None:
        save(uids[-1])
        return uids[-1]
    new = [u for u in uids if u > last]
    for uid in new[-MAX_PER_CHECK:]:
        _, parts = imap.uid("fetch", str(uid), "(BODY.PEEK[HEADER.FIELDS (FROM SUBJECT)])")
        header = next((p[1] for p in parts if isinstance(p, tuple)), b"")
        message = email.message_from_bytes(header)
        notify(decode(message["From"]), decode(message["Subject"]))
    if new:
        save(new[-1])
        return new[-1]
    return last


def watch():
    with imaplib.IMAP4_SSL(HOST) as imap:
        imap.login(secret("user"), secret("password"))
        imap.select("INBOX", readonly=True)
        last = check(imap, load())
        print("watching inbox", flush=True)
        while True:
            with imap.idle(duration=IDLE_SECONDS) as idler:
                for kind, _ in idler:
                    if kind == "EXISTS":
                        break
            last = check(imap, last)


def main():
    while True:
        try:
            watch()
        except Exception as error:
            print(f"mailnotify: {error}", file=sys.stderr, flush=True)
            time.sleep(RETRY_SECONDS)


if __name__ == "__main__":
    main()
