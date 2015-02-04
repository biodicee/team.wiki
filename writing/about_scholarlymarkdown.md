Scholarly Markdown
==================

Writing is a major part of scientific work. Therefore, we need to make the process of writing as painless as possible and focused on the text itself. In short, writing should be

 - platform and software independend (for collaboration)
 - documented, versioned and backed up (for quality control)
 - separated from layout issues and bibliography management (for clarity)
 - friction- and distractionless (simple, zen)


## Special requirements of scientific writing

The [Scholarly markdown wiki](https://github.com/scholmd/scholmd/wiki/Wish-list) gives an excellent overview over the challenges of scientific writing. They include

### References & Bibliography

Having a particular referencing style is not an issue of the actual writing process. It is a requirement of the journal, an issue that you do not want to bother with as an author.  
But it should be as easy as possible to cite a particular paper as you write and keep a register of the papers you refer to (a database).  
Formatting it properly is done *after* wrtiting, by an automatism. This keeps the bibliography clean and up to date. 

### Footnotes

Footnotes are references to a non-standardised content that appears at the bottom of a page, such as further text, equations, references. They are commonly used for author affiliations, but in some publications they also might be used within the text.
Classic Markdown does not support footnotes, but some markdown variants do, like pandoc or Multimarkdown.

### Equations & Code

In theoretical fields mathematical equations are a necessity. LaTeX is the most powerful tool to do that, but also classic word processors have their own way of implementing equations. In websites, equations can be rendered using formatting scripts.
Classic Markdown does not support equations, but other web-based scripts like MathJax can interpret particularly formatted text as equations. The only variant that includes equations directly is pandoc.

Reporting computer code makes research reproducible and more transparent. It enables reviewers to check for errors and avoids the propagation of false conclusions. Short functions can be embedded in papers. But apart from that you might want to embed code in documentation of your own work. Markdown has a native support for code blocks and inline code using backticks, ` ` `. 

### Figures with captions

Figures and images are delivering the message of a scientific text visually. Large sets of data can only be communicated visually with high degrees of detail. Scientific figures always come with an explanatory caption.

Classic Markdown does not support captions, since in websites, images are not accompanied by explaining text. But most variants that focus more on writing than on webcontent do provide figure captions.

### Tables with captions

### internal References

When creating long documents like a thesis, managing the correct references to Figures and tables throughout the text, over multiple chapters and sections is challenging if done by hand. Dynamic referencing ensures that the links do not break, even if you move a figure or paragraph. 

## Writing environment

What you need is a couple of software tools.

1. A text editor 
   any editor would do but to ease it you should chose one that has
   - markdown syntax highlighting
   - ideally one with a built in markdown preview, preferably with embedded figures (most do that, e.g. Atom, Markdownpad2)
   - math equations support (many do that using web based tools like MathJax, e.g. [Qute](http://www.inkcode.net/qute))
   - built in bibliography support (rare: that leaves RStudio, and some cloud service tools like Authorea)
   - render pdf files without too much effort (That narrows it down to [RStudio](http://www.rstudio.com/))
2. A markdown renderer. The most universal tool is pandoc.
3. LaTeX, to create pdfs from Markdown. In Windows that requires MikTeX.
4. A slim pdf viewer: [Sumatra pdf](http://www.sumatrapdfreader.org/), because it can update the pdf file without closing and re-opening.
5. Version control: git, of course


## RStudio has it all

For scientific writing, Rstudio has the most complete list of features. It comes for all platforms and allows to create dynamic reports in it's own syntax called [Rmarkdown](http://rmarkdown.rstudio.com/). It also has a built-in git client.
Of course in the first place RStudio is a integrated development environment for R. 

### Dynamic reports

There is a built in template and example that gets you started with a dynamic report in RStudio. Choose 'new file' and then 'R Markdown', which allows you to chose from templates for documents, presentations, and Shiny apps. You also can load own templates. 

#### configurations

Each file needs a yaml header, with the default settings

```markdown
---
title: "Title of Document"
author: "Firstname Lastname"
date: "Tuesday, February 03, 2015"
output: html_document
---
```

But many options are available here. The gears symbol opens a graphical user interface to select options, e.g. pdf output, word output, default size of figures, etc. You also can specify own templates for $\LaTeX$ or the bibliography and citation style (see [documentation](http://rmarkdown.rstudio.com/authoring_bibliographies_and_citations.html)). 


#### chose your output

You can structure your document in plain markdown syntax. Once you klick on 'Knit HTML', 'Knit PDF', 'Knit Word' the document will be created in the respective format. It is easy to switch between different types of output. That means you can generate quickly a pdf and a word document from the same text and data. That makes collaboration easy with people who do not like to work in plain text formats, but prefer commenting and reviewing in word. Also it is easy to create the output required by the journal. 

#### code chunks

The most amazing feature is that you can embed R code 'chunks' that will be executed to generate statistics and figures on the fly and embed them in the document. That way, your manuscript will be always up to date if you have to change something on the data or the statistical analyses. See the [documentation](http://rmarkdown.rstudio.com/authoring_rcodechunks.html).

