# imakeidx already runs makeindex from inside each lualatex pass, with the cookbook's index
# style (see \makeindex[options=-s cb-idxstyle] in cb-preamble.tex). latexmk runs makeindex
# as well, and by default without the style, so its index differed from imakeidx's and the
# two overwrote each other, costing an extra pass. Giving latexmk the same style makes both
# produce the same .ind, and the build settles in two passes.
$makeindex = 'makeindex -s cb-idxstyle %O -o %D %S';
