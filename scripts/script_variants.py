"""Compare each object script with the imported runtime and check its Play bindings."""
from collections import Counter
import json
import subprocess
from source_browser import ROOT, Sources, HOST_NOTES, load, runtime_index

def check():
    index=load(ROOT/"scl/index.json")
    raw=load(ROOT/"scl/instructions.json")
    db=Sources()
    runtime_index(db,raw,index)
    sites={}
    totals=Counter()
    for asset,objects in index["objects"].items():
        for oid,key in objects.items():
            match=db.matches[key]
            if match.get("template"):
                totals["different"]+=1
                sites.setdefault(asset,[]).append((int(oid),key))
            elif not match["names"]:
                # Two file programs, two bin controllers, four hidden
                # templates, Active Movie and two dormant helpers.
                assert int(key[:3]) in HOST_NOTES,(asset,oid,key)
                totals["host"]+=1
            else:
                assert match["status"]=="same instructions and initial fields"
                totals["exact"]+=1
    assert totals==dict(exact=1148,different=120,host=11),totals
    changes={key:m for key,m in db.matches.items() if m.get("template")}
    assert len(changes)==14
    print("Compared all 1,279 CD script bindings with the browser library.",flush=True)
    subprocess.run(["node","scripts/script-variants.mjs"],check=True,
        input=json.dumps(dict(sites=sites,changes=changes)).encode())

if __name__=="__main__":check()
