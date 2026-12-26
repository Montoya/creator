"""Write a complete native reference even when two recorders overlap."""
from contextlib import contextmanager
from pathlib import Path
import gzip
import io
import tempfile


@contextmanager
def compressed_reference(target: Path):
    # The first writer keeps a stable name for PARTIAL=1 comparisons.
    # Competing writers must never truncate a stream that is still open.
    pending = target.with_suffix(".tmp")
    try:
        stream = pending.open("xb")
    except FileExistsError:
        stream = tempfile.NamedTemporaryFile(
            dir=target.parent, prefix=target.stem+".", suffix=".tmp", delete=False
        )
        pending = Path(stream.name)
    try:
        with stream:
            with gzip.GzipFile(filename="",mode="wb",fileobj=stream,mtime=0) as blob:
                with io.TextIOWrapper(blob, encoding="utf-8") as text:
                    yield text
        pending.replace(target)
    except BaseException:
        pending.unlink(missing_ok=True)
        raise
