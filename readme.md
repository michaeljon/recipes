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

| Target           | What it does                                                       |
| ---------------- | ------------------------------------------------------------------ |
| `make`           | builds the book and copies it to `dist/miller-cooks.pdf`           |
| `make watch`     | the same, again on every save of a source file (Ctrl-C to stop)    |
| `make clean`     | removes the intermediate files, keeps the PDFs                     |
| `make distclean` | removes the intermediate files and the working PDF, leaves `dist/` |
| `make hooks`     | turns on the pre-commit hook (once per clone)                      |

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

## Macro reference

Everything here is defined in `cb-preamble.tex`. This is the working set for writing recipes, not an exhaustive list;
the title page, copyright page, and drawing macros are left out because you set them once and forget them (ahem).

### The shape of a recipe

```latex
\newpage

\RecipeNameAndYield{Name=Oatmeal Cookies, Yield=About 30 cookies, XRefLabel={desserts:oatmeal}}

\RecipeStory{\lettrine{I}{started with the} recipe from the top of the box ...}

\begin{IngredientsAndSteps}
    \ListIngredientsAndSteps
    {
        \fr1/2 cup butter, cold

        2 large eggs
    }
    {
        Heat the oven to 350\Degrees[F].

        Beat the butter and sugars until light and fluffy.
    }
\end{IngredientsAndSteps}

\begin{Tip}
    {Grated orange peel is nice in these.}
\end{Tip}
```

Inside the ingredient and step blocks a blank line is the separator: each paragraph is one ingredient or one numbered
step.

### Recipe structure

| Macro                                          | What it does                                                                                                                                                                      |
| ---------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `\RecipeNameAndYield{Name=..., Yield=...}`     | The recipe title, the yield line under it, the index entry, and the PDF bookmark. Keys are below.                                                                                 |
| `\RecipeStory{...}`                            | The indented story under the title. Start it with `\lettrine{T}{his is the}` for the drop cap.                                                                                    |
| `\RecipeStory[3]{...}`                         | Prints only the first 3 lines of the story; `\FinishRecipeStory` prints the rest later (after a photo, say).                                                                      |
| `\ChapterIntro{...}`                           | Same idea for the text under a chapter title. Also takes `[n]`, finished by `\FinishChapterIntro`.                                                                                |
| `\begin{IngredientsAndSteps}`                  | The two-column block that holds one or more `\ListIngredientsAndSteps`.                                                                                                           |
| `\ListIngredientsAndSteps{ingredients}{steps}` | Ingredient list, then numbered steps. Must be inside `IngredientsAndSteps`.                                                                                                       |
| `\ListIngredientsAndSteps[Sauce]{...}{...}`    | The same with a red heading; use several in one environment for a multi-part recipe.                                                                                              |
| `\ListIngredientsAndText{ingredients}{text}`   | For recipes with no real steps: ingredients in two columns, then full-width paragraphs, no numbers. Goes on its own, NOT inside `IngredientsAndSteps`. Takes the `[heading]` too. |
| `\IngredientsSeparatorClear`                   | A small gap inside an ingredient list (wet vs. dry, say). Give it its own paragraph.                                                                                              |
| `\IngredientsSeparator`                        | The same, but drawn as a row of dots.                                                                                                                                             |

Keys for `\RecipeNameAndYield`:

| Key                             | What it does                                                                                   |
| ------------------------------- | ---------------------------------------------------------------------------------------------- |
| `Name=`                         | The title. Wrap it in braces if it has a comma: `Name={Lemon Bars, Dad-style}`.                |
| `Yield=`                        | The italic line under the title. Optional.                                                     |
| `XRefLabel=`                    | A label so other recipes can refer to this one (see cross-references below). Optional.         |
| `IndexA=`, `IndexB=`, `IndexC=` | Up to three extra index entries for the recipe.                                                |
| `NoIdxName=1`                   | Keep the recipe's name out of the index (the `IndexA` entry is used for the bookmark instead). |

`IngredientsAndSteps` takes optional tuning keys for a recipe that almost fits on its page, for example
`\begin{IngredientsAndSteps}[AdjIFont=0.95, AddWidth=10]`. `AdjIFont` and `AdjSFont` scale the ingredient and step
fonts, `AdjIBaseline` and `AdjSBaseline` scale their line spacing, and `AddWidth` widens the block into both margins
by that many points.

### Measures and units

| Write                 | Get                                 | Notes                                                                    |
| --------------------- | ----------------------------------- | ------------------------------------------------------------------------ |
| `\fr1/2 cup`          | a proper 1/2 fraction, then a space | The space after the fraction is required; it ends the macro.             |
| `1\fr3/4 cups`        | 1 3/4 cups                          |                                                                          |
| `\frx1/2 -inch`       | the fraction with nothing after it  | For when the next thing is punctuation or a hyphen.                      |
| `\Tbl butter`         | tablespoon butter                   | Adds its own trailing space.                                             |
| `2 \Tbl[s] butter`    | 2 tablespoons butter                | With `[s]` there is no trailing space, so type one.                      |
| `\tsp`, `\tsp[s]`     | teaspoon, teaspoons                 | Same rules as `\Tbl`.                                                    |
| `\Pd`, `\Pd[s]`       | pound, pounds                       |                                                                          |
| `\Ounce`, `\Ounce[s]` | ounce, ounces                       |                                                                          |
| `350\Degrees[F]`      | 350 degrees F, with the degree sign | Plain `\Degrees` gives the sign and a space.                             |
| `\Inch{12}`           | 12-inch                             |                                                                          |
| `\AxB{9}{13}`         | 9 x 13                              | `\AxB{9}{13}[-inch]` appends the suffix; `\Inch{\AxB{8}{8}}` also works. |
| `\AxBxC{9}{13}{2}`    | 9 x 13 x 2                          |                                                                          |

Do not use `\frac`; that's math mode, and the build stops with "Missing $ inserted".

### Oven shorthand

| Macro                                                     | What it prints                                                            |
| --------------------------------------------------------- | ------------------------------------------------------------------------- |
| `\PreheatR{350}`                                          | "Preheat oven to 350 degrees regular oven." with the little oven drawing. |
| `\PreheatC{325}`                                          | The same for convection.                                                  |
| `\BakeUntil{Min=16, Max=18, GBrown=1}`                    | "Bake about 16-18 minutes, until golden brown".                           |
| `\BakeUntil{Min=30, TPick=1}`                             | "Bake about 30 minutes, until toothpick tests clean".                     |
| `\BakeUntil{Min=10, Max=12, Until={until the edges set}}` | Your own ending.                                                          |

### Callout boxes

All three take their text as one braced argument inside the environment:

```latex
\begin{ChefNotes}
    {Do not overbake these.}
\end{ChefNotes}
```

| Environment | Box title                      | Frame |
| ----------- | ------------------------------ | ----- |
| `Tip`       | Food for Thought               | red   |
| `Cheffy`    | Let's Get Cheffy               | blue  |
| `ChefNotes` | Chefnotes, with the chef's hat | green |

### Cross-references

Give the target recipe a label, then point at it from anywhere:

```latex
\RecipeNameAndYield{Name=Roasted tomato salsa, XRefLabel={misc:roasted-salsa}}

It goes nicely with the \RecipeRef{misc:roasted-salsa}  (page \RecipePageNo{misc:roasted-salsa}).
```

| Macro                  | What it prints                |
| ---------------------- | ----------------------------- |
| `\RecipeRef{label}`    | The recipe's name, as a link. |
| `\RecipePageNo{label}` | The page it is on, as a link. |

The label is whatever you gave `XRefLabel`, which is not necessarily the file name. Don't use `\ref` for these; the
real label has a `recipe:` prefix and `\ref` would print the chapter number anyway. A label that doesn't exist fails
the build.

### Photos

```latex
\begin{figure}[!hp]
    \centering
    \captionsetup{labelformat=empty}
    \includegraphics[width=\textwidth]{img/oatmeal-cookies.jpg}
\end{figure}
```

`\SideBySide{img/a.jpg}{img/b.jpg}` puts two photos next to each other; it takes optional
`[LeftCaption=..., RightCaption=..., VertAlign=t]`.

### Odds and ends

| Macro                            | What it does                                                                              |
| -------------------------------- | ----------------------------------------------------------------------------------------- |
| `\Recipe{Habanero Simple Syrup}` | Sets a recipe name in italic semibold, for mentioning one in running text without a link. |
| `\Quote{classic}`                | Proper curly quotes around the text.                                                      |
| `\EditNote{check this amount}`   | Red text, for notes to yourself that should not survive to print.                         |
| `\Attribution{-- Grandma}`       | Right-aligned italic line, for crediting a source.                                        |
| `\InsertHiddenLines{3}`          | Three blank lines of vertical space.                                                      |
| `\textsb{...}`, `\textk{...}`    | Semibold and black weights, alongside the usual `\textbf`.                                |

### Switches at the top of the preamble

| Switch               | Currently | What it controls                                                                                                        |
| -------------------- | --------- | ----------------------------------------------------------------------------------------------------------------------- |
| `\MakeCookbooktrue`  | on        | Use the free fonts in `fonts/` (EB Garamond, Lato). Off means Adobe Garamond Pro and Myriad Pro.                        |
| `\CookbookDraftfalse`| off       | On gives the draft layout: the 8 x 10 inch page centered on letter paper with crop marks. Off is a true 8 x 10 page.    |
| `\HyperReftrue`      | on        | Links and PDF bookmarks. With it off, `\RecipeRef` falls back to "the recipe on page N".                                |
