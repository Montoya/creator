"""Package only the English browser import and its notice for GitHub Pages."""
from hashlib import sha256
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

from offline import assets
from package_game import ROOT

archive = ROOT / "analysis/creator-assets-v1.zip"
files = dict(assets())
if len(files) != 1731 or not {"art/library.bin", "art/native.bin", "art/indices.png",
                              "art/trainer/files.json", "art/effects.bin"} <= files.keys():
    raise SystemExit("Expected 1,731 English browser resources. Check the CD import.")
files["Licenses/Creator-License.txt"] = ROOT / "analysis/Creator-License.txt"
with ZipFile(archive, "w") as output:
    for name, path in files.items():
        output.writestr(ZipInfo(name), path.read_bytes(), compress_type=ZIP_DEFLATED)
with ZipFile(archive) as check:
    assert all(check.read(name) == path.read_bytes() for name, path in files.items())
print(sha256(archive.read_bytes()).hexdigest(), archive)
