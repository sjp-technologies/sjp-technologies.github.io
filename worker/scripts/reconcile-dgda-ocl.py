import json, urllib.request, urllib.parse, re, collections, pathlib
BASE = "https://api.tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/concepts/"
def get_json(url):
    req=urllib.request.Request(url, headers={"User-Agent":"MediSondhan-DGDA-Reconciliation/1.0","Accept":"application/json"})
    with urllib.request.urlopen(req, timeout=90) as r: return json.load(r)
def fetch_ocl():
    page=1; url=BASE+"?"+urllib.parse.urlencode({"limit":1000,"page":page})
    rows=[]; seen=set(); pages=0
    while url:
        if url in seen: raise RuntimeError("Pagination loop at "+url)
        seen.add(url)
        data=get_json(url); pages+=1
        if isinstance(data,list):
            batch=data; nxt=None
        elif isinstance(data,dict):
            batch=data.get("results")
            nxt=data.get("next")
        else:
            raise RuntimeError("Unexpected OCL response type: "+type(data).__name__)
        if not isinstance(batch,list):
            raise RuntimeError("OCL response has no results list: "+str(data)[:1000])
        rows.extend(batch)
        if nxt:
            if nxt.startswith("/"):
                nxt="https://api.tr.ocl.dghs.gov.bd"+nxt
            url=nxt
        elif len(batch)==1000:
            page+=1
            url=BASE+"?"+urllib.parse.urlencode({"limit":1000,"page":page})
        else:
            url=None
        if pages>100:
            raise RuntimeError("Unexpectedly high page count; refusing partial export")
    if len(rows) != 39196:
        raise RuntimeError(f"Incomplete DGHS OCL export: expected 39196 concepts, retrieved {len(rows)} across {pages} pages. No reconciliation report will be published.")
    return rows,pages
def main():
    root=pathlib.Path("worker/data/dgda-staging/source-snapshot-2026-12-06"); src=[]
    for i in range(1,6):
        data=json.loads((root/f"allopathic-{i}.json").read_text(encoding="utf-8"))
        if isinstance(data,dict): data=data.get("data",data.get("results",[]))
        src.extend(data)
    ocl,pages=fetch_ocl(); ocl_by=collections.defaultdict(list); malformed=[]
    for x in ocl:
        cid=str(x.get("id") or x.get("source_concept_id") or x.get("concept_id") or ""); dar=cid.split("--",1)[0]
        if re.match(r"^\d{3}-\d{4}-\d{3}$",dar): ocl_by[dar.upper()].append(x)
        else: malformed.append(cid)
    source_by=collections.defaultdict(list); missing=[]
    for x in src:
        dar=re.sub(r"\s+","",str(x.get("DAR") or "")).upper()
        if dar: source_by[dar].append(x)
        else: missing.append(x)
    sk,ok=set(source_by),set(ocl_by); matched=sk&ok; absent=sk-ok; only=ok-sk
    dup={k:v for k,v in source_by.items() if len(v)>1}; conflicts=[]
    for k,vs in dup.items():
        sig={(str(v.get("Generic Name","")).strip().lower(),str(v.get("Brand Name","")).strip().lower(),str(v.get("Strength","")).strip().lower(),str(v.get("Name of the Pharmaceutical","")).strip().lower()) for v in vs}
        if len(sig)>1: conflicts.append((k,vs))
    out=["# Allopathic dataset vs DGDA OCL reconciliation","",f"- OCL pages fetched: {pages}",f"- Allopathic source rows: {len(src)}",f"- Source unique DARs: {len(sk)}",f"- Source duplicate-DAR extra rows: {sum(len(v)-1 for v in dup.values())}",f"- OCL concepts retrieved: {len(ocl)}",f"- OCL valid-format DARs: {len(ok)}",f"- OCL malformed/non-standard IDs: {len(malformed)}",f"- Source DARs found in OCL: {len(matched)}",f"- Source DARs not found in OCL: {len(absent)}",f"- OCL DARs not in source snapshot: {len(only)}",f"- Source rows missing DAR: {len(missing)}",f"- Duplicate DAR groups: {len(dup)}",f"- Conflicting duplicate DAR groups: {len(conflicts)}","","DAR presence does not prove current registration status, brand identity, strength, or clinical approval.","","## Source DARs absent from OCL",""]
    out += [f"- {k}: {source_by[k][0].get('Brand Name','')} | {source_by[k][0].get('Generic Name','')} | {source_by[k][0].get('Name of the Pharmaceutical','')}" for k in sorted(absent)]
    out += ["","## Duplicate DAR conflicts",""]
    for k,vs in sorted(conflicts): out.append(f"- {k}: "+"; ".join(f"{v.get('Brand Name','')} / {v.get('Generic Name','')} / {v.get('Strength','')} / {v.get('Name of the Pharmaceutical','')}" for v in vs))
    out += ["","## OCL-only DAR sample (first 100)",""]+[f"- {k}: {str(ocl_by[k][0].get('display_name') or ocl_by[k][0].get('name') or '')[:160]}" for k in sorted(only)[:100]]
    pathlib.Path("worker/data/dgda-staging/reconciliation-report-2026-12-06.md").write_text("\n".join(out)+"\n",encoding="utf-8")
    pathlib.Path("worker/data/dgda-staging/dar-duplicate-review-2026-12-06.json").write_text(json.dumps([{"dar":k,"source_rows":v} for k,v in sorted(dup.items())],ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    print("\n".join(out[:25]))
if __name__=="__main__": main()
