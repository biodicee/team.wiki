Markdown
========

**Markdown** is a simple scripting language. It allows to focus on the writing without bothering too much time with the markup. At the same time, the `.md` files are simple textfiles that are human readable and not littered with confusing markup as it would be in *html* or *LaTeX*.
However, Markdown is quite powerful, because it can be translated into *.doc*, *.html* or *.pdf* via *LaTeX* if needed.

## When to use Markdown

Markdown was developed in the first place to write text for websites. The markup is easy to translate into html and there is a wealth of web-based writing services in Markdown. Blogs and Forums use it to enable the authors to specify simple formatting.

Markdown is interpreted by GitHub (and GitList) to make nicely looking text sites. We  use this for our lab-docs pages, since gitbook parses a complete website from a collection of Markdown documents. Thus, it is perfect for documentation of scientific projects.

*RStudio* has Markdown capability, which means that if you use it to open or create *.md* files, you will get Syntax highlighting and a simple preview. RStudio also offers an own R-markdown variant `.Rmd` which can include code for figures or statistics, or variables inside the text. This file is then parsed via a package called [knitr]() into images and markdown code which can be translated into a pdf or website. It is meant to be a dynamic report format which allows you to easily edit your data and then process everything automatically into an updated report.
Some people use this toolchain to write full scientific papers in Markdown. The  'reproducible research' movement promotes this way of writing reports.

You also can write Presentations in that format.

Finally, there is [pandoc](), a 'swiss army knife' for text documents. It is a little software tool that is capaple of translating Markdown files into any other format and vice versa. It also has an extended functionality that allows including LaTeX math and Bibliographies in your documents, making it the perfect tool if you want to write Manuscripts in Markdown.

There is a community on the internet for discussing issues and tools for [Scholarly Markdown](https://github.com/scholmd/scholmd/wiki). Some Web-platforms provide everything you need for the actual writing process as a cloud service (e.g. the [open science framework](https://osf.io/) or [authorea](https://www.authorea.com/)). A self-hosted webeditor for scientific writing is [Markx](https://github.com/yoavram/markx) ([preview](http://markx.herokuapp.com/)). 

<!-- Markdown also allows easily the inclusion of code snippets. However, since *GitHub* is blocking the execution of other scripts (like *Javascript*) it is by default not possible to embed LaTeX equations in a seamless way. I will try to find a way to implement this in our self-hosted *GitList*. -->

## How to use Markdown
This is a collection of the most important formatting concepts for Markdown.

### Headings

There are two ways of marking headings in Markdown. The first works via an underlining of the headline.

		High level header
		=================


		Low level header
		----------------

The second method is using the hash (`#`) and this allows several layers of headlines.

		# First level header

		## Second level header

		### Third level header

Very simple.

### Highlighting of text

You can use asterisks (`*`) to make text bold or italic.

		*This text* will be italic, while **this** will be bold.

renders: *This text* will be italic, while **this** will be bold.

You can strikethrough text with double tilde around the word (`~~`)

	  ~~I did not mean to write that~~

becomes: ~~I did not mean to write that~~

### Code

The strength of Markdown is the embedding of code. You can highlight text inline to be some snippet of code, a function, a variable or whatever it is you type into a command line tool or send to a compiler. This is done by using *back*ticks (\`) around the code (Not an inverted comma!).

    	Please use function `super()` to produce amazing results!

Much more important is the embedding of code blocks that appear highlighted in a box (like all the boxes on this page).

		The default code box in Markdown is prompted by a simple indentation of four spaces or one tab.

			 $ a <- c(23,21,24,53,12,34)
			 $ mean(a)
			 $ sd(a)

		It is important to keep one empty line before and after a code block.
<!--
GitHub flavoured Markdown is a bit more ambitious by providing a *fenced* code block which is labelled by a tripple backtick.

		GitHub flavoured code boxes additionally enable also the specification of a programming language for syntax highlighting. Very fancy.

		``` R
		a <- c(23,21,24,53,12,34)
		mean(a)
		sd(a)
		```

The latter will produce an outcome like this:

``` R
a <- c(23,21,24,53,12,34)
mean(a)
sd(a)
```
-->

## Math

Thanks to a script called MathJax, the labdocs are able to view TeX math. You can put it inline, using `$ ... $`. Just like in this example, `$ \rho_+ $`, which appears as,  $ \rho_+ $.

You also can insert complex equations in between of double dollar signs, `$$ ... $$`.

 `$$ a_{ij} = \frac{\nu_i + b^\beta}{1 + \eta_j} $$`

is rendered to:

$$ a_{ij} = \frac{\nu_i + b^\beta}{1 + \eta_j} $$

Few Markdown interpreters and editors are capable of doing this by default. You can use RStudio for instance to preview your embedded math. For writing Manuscripts in Markdown, this might be indispensable. Custom templates and style sheets allow to include this feature with a little extra work.

## further reading

Check the  [documentation](http://daringfireball.net/projects/markdown/syntax) for all syntax and [GitHub flavoured Markdown](https://help.github.com/articles/github-flavored-markdown) for additional stuff that GitHub can do when visualising Markdown documents.
