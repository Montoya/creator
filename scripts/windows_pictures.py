"""Reproduce the VB5 Image control's bitmap reduction at both sizes."""
from pathlib import Path
from PIL import Image


def stretch_and(source, width, height):
    # frmWiz sets Stretch=True. GDI's BLACKONWHITE mode combines every
    # source scan and column assigned to a target pixel using bitwise AND.
    def collapse(image, size):
        data = image.load()
        length, rows = image.size
        bounds = [(x * length + size // 2) // size for x in range(size + 1)]
        out = Image.new("RGB", (size, rows))
        pixels = out.load()
        for y in range(rows):
            for x, (a, b) in enumerate(zip(bounds, bounds[1:])):
                r,g,blue = data[a, y]
                for i in range(a+1,b):
                    p,q,s = data[i,y]
                    r &= p
                    g &= q
                    blue &= s
                pixels[x,y] = r,g,blue
        return out

    transpose = Image.Transpose.TRANSPOSE
    small = collapse(source.convert("RGB"),width)
    return collapse(small.transpose(transpose),height).transpose(transpose)


def sound_panel(art):
    with Image.open(art / "sound-slot.png") as frame:
        assert frame.size == (43,30)
        stretch_and(frame,34,23).save(art / "SOUND_800_SLOT.png")
        frame.convert("RGB").save(art / "SOUND_1024_SLOT.png")


def navigation_images(art):
    # ConsoleList takes its size from the first image (road). The
    # small layout reuses the 100-pixel horizon while traversing.
    with Image.open(art / "NAV_800_ROAD.png") as road, Image.open(art / "NAV_800_HORIZON.png") as horizon:
        assert road.size == (80,80) and horizon.size == (100,100)
        stretch_and(horizon,*road.size).save(art / "NAV_800_TRAVERSE.png")


def path_buttons(art, controls):
    # On the path-only form VB reuses the smaller return Image as OK.
    # The centre row and column combine with their neighbours in GDI.
    for size, forms in controls.items():
        _, _, w, h = forms["frmMinifig"]["But_Minifig_pane(2)"]
        for state in ("ON", "OFF"):
            with Image.open(art / f"BUT_{size}_OK_{state}.png") as frame:
                stretch_and(frame, w, h).save(art / f"BUT_{size}_PATH_OK_{state}.png")


def wizard_frames(art):
    for n in range(1,29):
        with Image.open(art / f"WIZ_1024-{n}.png") as frame:
            assert frame.size == (127,127)
            stretch_and(frame,100,100).save(art / f"WIZ_800-{n}.png")


if __name__ == "__main__":
    wizard_frames(Path("public/art"))
    sound_panel(Path("public/art"))
    navigation_images(Path("public/art"))
    import json
    art = Path("public/art")
    path_buttons(art, json.loads((art / "timers.json").read_text())["controls"])
