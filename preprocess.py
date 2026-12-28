"""Turn the NKR synthetic breast xlsx into one JSON instance per row of the
NkrBreastSyntheticRow logical model, ready for StructureMap $transform.

usage: python preprocess.py data-input/NKR_IKNL_breast_syntheticdata.xlsx data-input/rows [--limit N]
"""
import json, sys, pathlib
import pandas as pd

MODEL = "https://iknl.nl/fhir/StructureDefinition/NkrBreastSyntheticRow"
INTS = {"leeft", "incjr", "vit_stat_int", "ond_lymf", "pos_lymf", "tum_afm"}

def norm(v):
    """'2.0' -> '2', blanks/NA -> None, everything else unchanged."""
    if v is None or (isinstance(v, float) and pd.isna(v)):
        return None
    s = str(v).strip()
    if s in ("", "NA", "nan"):
        return None
    if s.endswith(".0") and s[:-2].lstrip("-").isdigit():
        s = s[:-2]
    return s

def row_to_instance(row):
    inst = {"resourceType": MODEL}
    for col, val in row.items():
        v = norm(val)
        if v is None:
            continue
        inst[col] = int(v) if col in INTS else v
    return inst

def main():
    src, out = sys.argv[1], pathlib.Path(sys.argv[2])
    limit = int(sys.argv[sys.argv.index("--limit") + 1]) if "--limit" in sys.argv else None
    out.mkdir(parents=True, exist_ok=True)
    df = pd.read_excel(src, sheet_name="in", dtype=str, nrows=limit)
    for _, row in df.iterrows():
        inst = row_to_instance(row)
        (out / f"{inst['key_eid']}.json").write_text(json.dumps(inst, indent=2))
    print(f"wrote {len(df)} instances to {out}")

if __name__ == "__main__":
    main()
