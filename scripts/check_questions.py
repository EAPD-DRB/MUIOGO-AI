#!/usr/bin/env python3
"""Check that the installer's questions read what a person types when its input is a pipe.

Under `curl ... | sh` the installer's standard input is the download, not the keyboard, so it
reads answers from the terminal itself. This runs the installer's own question functions inside
a pseudo-terminal with standard input replaced by a pipe, types two answers, and checks both
arrive. macOS and Linux only (Windows reads its console directly). Exit 0 when they do.

    python3 scripts/check_questions.py
"""
import os
import pty
import select
import sys
import time
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parent
CHILD = f"""
import sys
sys.path.insert(0, {str(SCRIPTS)!r})
import _common as c
folder = c.ask("  Install where? [default] ")
yes = c.prompt_yn("Continue?", False)
print("RESULT", repr(folder), repr(yes))
"""


def main():
    if os.name == "nt":
        print("skipped: Windows reads its console directly")
        return 0
    pid, fd = pty.fork()
    if pid == 0:
        r, _ = os.pipe()
        os.dup2(r, 0)                   # standard input is a pipe, as under curl | sh
        os.execv(sys.executable, [sys.executable, "-c", CHILD])
    out, sent, start = b"", 0, time.time()
    while time.time() - start < 30:
        ready, _, _ = select.select([fd], [], [], 1)
        if not ready:
            continue
        try:
            data = os.read(fd, 1024)
        except OSError:
            break
        if not data:
            break
        out += data
        if sent == 0 and b"Install where?" in out:
            os.write(fd, b"/tmp/typed-folder\n")
            sent = 1
        elif sent == 1 and b"Continue?" in out:
            os.write(fd, b"y\n")
            sent = 2
    os.waitpid(pid, 0)
    text = out.decode(errors="replace")
    if "RESULT '/tmp/typed-folder' True" in text:
        print("questions read the typed answers with input piped: PASS")
        return 0
    print("questions did NOT read the typed answers with input piped: FAIL")
    print(text)
    return 1


if __name__ == "__main__":
    sys.exit(main())
