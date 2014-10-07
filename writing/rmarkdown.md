# Rmarkdown

As noted above, RStudio provides an own Markdown flavour which is specialised on scholarly writing. From RStudio version 0.98.945 RMarkdown2 is included which by default provides all you need for research reports and manuscripts.

That is:

 - writing Markdown
 - paste in R code (for dynamic reports)
 - Bibliographies
 - Footnotes
 - Math support
 - export to html (for preview), pdf and docx

I will document here how a manuscript can be written using this functionality.


## Basics
Rmarkdown is just like Markdown. But it allows you to specify a yaml header that tells the parser how to handle certain prompts, such as the bibliographies or figures, depending on the output format (pdf or html or docx).


## Dynamic reports

The idea of RMarkdown is to embed dynamic results, like statistical output or figures, in the written text.

To achieve that, first think about the structure of your entire project and how you can embed the writing process in it.

This works by embedding so called 'chunks' which are placed between the chunk tags (three backticks), like this:

```
```{r}



``` '
```

In RStudio, chunks can be inserted using a button.

Using these, results of the analyses could be loaded in the workspace at the top of the Rmarkdown document, so you can call variables later in the text. You also could embed the full statistical calculations in the text.
