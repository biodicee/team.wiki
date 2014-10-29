Scholarly Markdown
==================

Writing is a major part of scientific work. Therefore, we need to make the process of writing as painless as possible and focused on the text itself. In short, writing should be

 - platform and software independend (for collaboration)
 - documented, versioned and backed up (for quality control)
 - separated from layout issues (for clarity)
 - friction- and distractionless (simple, zen)


## Special requirements of scientific writing

The [Scholarly markdown wiki](https://github.com/scholmd/scholmd/wiki/Wish-list) gives an excellent overview over the challenges of scientific writing.

### References & Bibliography
Having a particular referencing style is not an issue of the actual writing process. It is a requirement of the journal, an issue that you do not want to bother with as an author.

But it should be as easy as possible to cite a particular paper as you write and keep a register of the papers you refer to (a database).

Formatting it properly is done *after* wrtiting by an automatism.

### Footnotes

Footnotes are references to a non-standardised content that appears at the bottom of a page, such as further text, equations, references. They are commonly used for author affiliations, but in some publications they also might be used within the text.
Classic Markdown does not support footnotes, but some markdown variants do, like pandoc or Multimarkdown.

### Equations

In theoretical fields mathematical equations are a necessity. LaTeX is the most powerful tool to do that, but also classic word processors have their own way of implementing equations. In websites, equations can be rendered using formatting scripts.

Classic Markdown does not support equations, but other web-based scripts like MathJax can interpret particularly formatted text as equations. The only variant that includes equations directly is pandoc.

### Figures with captions

Figures and images are delivering the message of a scientific text visually. Large sets of data can only be communicated visually with high degrees of detail. Scientific figures always come with an explanatory caption.

Classic Markdown does not support captions, since in websites, images are not accompanied by explaining text. But most variants that focus more on writing than on webcontent do provide figure captions.

### Tables with captions

### internal References
to Figures and tables, chapters and sections.

## Writing environment

What you need is a couple of software tools.

1. A text editor 
   any editor would do but to ease it you should chose one that has
   - markdown syntax highlighting
   - ideally one with a built in markdown preview, preferably with embedded figures (most do that, e.g. Atom, Markdownpad2)
   - math equations support (many do that using web based tools like MathJax, e.g. [Qute](http://www.inkcode.net/qute))
   - built in bibliography support (rare: that leaves RStudio, and some cloud service tools like Authorea)
   - render pdf files without too much effort (That narrows it down to RStudio)
2. A markdown renderer. The most universal tool is pandoc.
3. LaTeX, to create pdfs from Markdown. In Windows that requires MikTeX.
4. A slim pdf viewer: Sumatra pdf, because it can update the pdf file noiselessly, without closing and re-opening.
5. Version control: git, of course

## Markdown flavours

There are many programs that allow writing markdown, but they rely mostly on the same parsers, i.e. programs that translate Markdown into html (mostly) and other formats. 

### conventional Markdown

### Pandoc

### Multimarkdown

### GitHub flavour

