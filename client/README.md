# muiogo-client

The `muiogo-ai` command, and the small Python client behind it. It does the mechanical work of talking to
MUIOGO: sessions, cases, runs, downloads. Judgment and analysis live in the skills.

The installer sets it up. `muiogo-ai` is this package's `muiogo` command, tied to one installation. What each
web address of MUIOGO expects and returns is in [../docs/API_ENDPOINTS.md](../docs/API_ENDPOINTS.md).

## Working on it

```bash
uv sync                                          # in this folder
uv run muiogo serve --root /path/to/MUIOGO       # MUIOGO without a browser; Ctrl+C stops it
uv run muiogo cases
uv run muiogo run --case "CLEWs Demo" --run REF
uv run muiogo results --case "CLEWs Demo" --run REF --out ./ref-results
```

From Python:

```python
from muiogo_client import MuiogoClient, MuiogoServer

server = MuiogoServer("/path/to/MUIOGO").start()
client = MuiogoClient()
client.run("CLEWs Demo", "REF")                  # writes the input and solves it with CBC
client.download_all_csvs("CLEWs Demo", "REF", "out/")
server.stop()
```

- `run` returns when the solve ends, and raises `MuiogoError` when it fails: MUIOGO answers "200 OK" even then.
- Use the CBC solver, the default. MUIOGO's GLPK option does not solve its current models.
