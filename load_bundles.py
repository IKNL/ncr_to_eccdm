"""Loads every Bundle in a folder into a FHIR server, such as a local HAPI.

    python3 load_bundles.py data-output/bundles
    python3 load_bundles.py data-output/bundles --server http://localhost:8080/fhir

Each Bundle is a transaction: the server stores all its resources, or none of them.
The resources have fixed ids, so loading them again updates them and makes no duplicates.
Bundles that fail are listed on screen; the exit code is then 1.
"""
import argparse
import http.client
import json
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.error import HTTPError
from urllib.request import ProxyHandler, Request, build_opener

parser = argparse.ArgumentParser(description="Load all Bundles in a folder into a FHIR server.")
parser.add_argument("folder", type=Path)
parser.add_argument("--server", default="http://localhost:8080/fhir", help="base URL (default: %(default)s)")
parser.add_argument("--workers", type=int, default=4, help="Bundles sent at the same time (default: %(default)s)")
args = parser.parse_args()
server = args.server.rstrip("/")
opener = build_opener(ProxyHandler({}))  # talk to the server directly, also when a proxy is set
stop = threading.Event()


def reason(error):
    """The server's own explanation, if it sent an OperationOutcome."""
    body = error.read().decode("utf-8", "replace")
    try:
        text = "; ".join(i.get("diagnostics") or i.get("code", "") for i in json.loads(body)["issue"])
    except (ValueError, KeyError, TypeError, AttributeError):
        text = body.strip()
    return f"HTTP {error.code} " + " ".join(text.split())[:500]


def load(path):
    """Sends one Bundle. Returns None if it was stored, otherwise the reason it was not."""
    if stop.is_set():
        return "not sent"
    request = Request(server, data=path.read_bytes(), headers={
        "Content-Type": "application/fhir+json", "Accept": "application/fhir+json", "Prefer": "return=minimal"})
    for attempt in range(3):
        try:
            with opener.open(request, timeout=120) as response:
                response.read()
            return None
        except HTTPError as error:
            message = reason(error)
            if error.code not in (409, 429, 503):  # these can pass on a second try
                return message
        except (OSError, http.client.HTTPException) as error:
            message = f"no answer from the server: {error}"
        time.sleep(attempt + 1)
    return message


# Check the address first, so a wrong one gives one message instead of one per Bundle.
try:
    with opener.open(Request(server + "/metadata", headers={"Accept": "application/fhir+json"}), timeout=60) as response:
        if json.load(response).get("resourceType") != "CapabilityStatement":
            raise ValueError("the answer is not a FHIR CapabilityStatement")
except (OSError, ValueError, AttributeError, http.client.HTTPException) as error:
    sys.exit(f"No FHIR server found at {server} ({error}).\nIs it running? Set another address with --server.")

files = sorted(args.folder.glob("*.json"))
if not files:
    sys.exit(f"No .json files in {args.folder}")

start = time.time()
failed = 0
with ThreadPoolExecutor(args.workers) as pool:
    try:
        for done, (path, problem) in enumerate(zip(files, pool.map(load, files)), 1):
            if problem:
                failed += 1
                print(f"FAILED {path.name}  {problem}")
            if done % 1000 == 0:
                print(f"{done} of {len(files)} Bundles done", flush=True)
    except KeyboardInterrupt:
        stop.set()
        sys.exit("\nStopped. Run the same command to start again; Bundles already loaded are not duplicated.")

seconds = time.time() - start
print(f"{len(files) - failed} loaded, {failed} failed, {seconds:.0f} s, {1000 * seconds / len(files):.0f} ms per Bundle")
sys.exit(1 if failed else 0)
