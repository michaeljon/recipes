# The Miller Family _Cooks Stuff_

This is the start of Caitlyn's cookbook. Sure, there are a few non-minor things on this list (particularly
all the Margarita recipes) but most are things that we make often. Eventually we'll get around to making
this look like a real cookbook. Well, at least we'll make it so it's nicely formatted so Caitlyn can take
it with her wherever she might go.

This "cookbook" got it's start because Caitlyn loves to cook but wanted to make sure she
had "all the recipes" in hand in case she needed them. Many, but not most, of these came
from somewhere else but have been heavily modified to meet the weird dietary needs of the
Miller Family. They're not too weird that a "normal" person would find these recipes
strange or gross. In fact, quite the opposite.

Enjoy.

You can find the cookbook [in the PDF file](./dist/miller-cooks.pdf).

## Building

You don't need to build anything to read the book; the link above is the current PDF. This is for changing it.

You need a TeX Live install with `lualatex`, `latexmk`, and `makeindex`. The fonts are in the repo, so there's nothing
else to install.

| Target           | What it does                                                          |
| ---------------- | --------------------------------------------------------------------- |
| `make`           | builds the book and copies it to `dist/miller-cooks.pdf`              |
| `make watch`     | the same, again on every save of a source file (Ctrl-C to stop)       |
| `make clean`     | removes the intermediate files, keeps the PDFs                        |
| `make distclean` | removes the intermediate files and the working PDF, leaves `dist/`    |
| `make hooks`     | turns on the pre-commit hook (once per clone)                         |

A broken cross-reference (a `\RecipeRef` or `\RecipePageNo` whose label doesn't exist) fails the build and names the
label, so a `??` never makes it into `dist/`.

The build happens in place, so a working `miller-cooks.pdf` shows up next to the sources (it's ignored by git). The
copy in `dist/` is the one that gets committed, so commit it along with whatever recipe change produced it.

Run `make hooks` once after cloning and git handles that for you: any commit that touches the content (a `.tex` file,
a photo, a font) rebuilds the book first and adds the fresh `dist/miller-cooks.pdf` to the same commit. If the build
fails, the commit is stopped; `git commit --no-verify` skips the hook. The hook is `.githooks/pre-commit`.

The book has to be built with `lualatex` (the preamble uses `fontspec`); `pdflatex` will fall over immediately. The
VS Code LaTeX Workshop auto-build is turned off for this workspace so it doesn't fight with `make`.

## Layout

```
miller-cooks.tex        the root document: front matter, one \include per chapter, index
latexmkrc               latexmk settings (keeps its makeindex run in step with the preamble's)
cb-preamble.tex         packages, fonts, page geometry, and all the recipe macros
cb-frontmatter.tex      title page and friends
cb-idxstyle.ist         makeindex style for the recipe index
cb-lettrine.cfl         drop-cap settings
chapters/
  desserts/
    desserts.tex        the \chapter, its intro, and one \input per recipe
    oatmeal-cookies.tex one recipe per file
    ...
  mains/
  ...
.githooks/              the pre-commit hook that keeps dist/ current
dist/                   the built PDF, checked in so nobody has to build it to read it
fonts/                  EB Garamond, Lato, Italianno (all OFL), plus Myriad Pro
img/                    photos, as JPEGs sized for the page
```

Every chapter is a directory under `chapters/` holding a chapter file of the same name and one file per recipe.

## Adding a recipe

1. Copy an existing recipe file in the right chapter directory and name it after the recipe (lowercase, hyphens).
2. Add an `\input{chapters/<chapter>/<recipe>}` line to the chapter file. The order of those lines is the order in
   the book.
3. Photos go in `img/` as JPEGs. About 1840 pixels wide is plenty for a full-width photo; anything bigger just makes
   the PDF fatter.

A new chapter is a new directory with its own chapter file, plus an `\include` line in `miller-cooks.tex`.

The next batch of recipes to capture

- **Mom**: meat sauce, chk parmesan, nummy chk and pasta, tacos, chili, peanut butter/chocolate chip cookies,
  biscotti, kim's sugar cookies, frozen strawberry squares

- **Dad**: tacos, super bowl chicken nuggets, taquitos, blackened chicken, grilled chk, grilled potatoes,
  sugar cookies, chicken / turkey soup, vegetable soup, award-winning (adult) brownies, french bread, chili,
  deviled eggs, lasagna, chicken picatta, chicken marsala, grilled lemon chicken, potato salad,
  lemon cheese cake

- **Caitlyn**: chicken fingers

- **PopPop**: black bean dip
