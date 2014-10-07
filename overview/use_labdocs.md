The **labdocs** repository
==========================


** PLEASE UPDATE! This section is deprecated since we are running the labdocs now as an interactive gollum wiki ** 

The webbook you are reading right now could also be called a structured wiki. It contains a constantly growing collection of information on the work in our small [team](team.md).

## website
The website can only be accessed from the university network or if logged in via a VPN. It is automatically generated using [gitbook](http://www.gitbook.io/) from a git repository hosted on our workstation.

## the git repository
This is not much more than a directory containing loose text files and a table of contents (in the file SUMMARY.md). It is under version control using git. This enables the members of our team to download the content and make changes and upload it again to the workstation.

## contribute

On your local clone of the labdocs, you can edit and add files anytime.

All documents here should be written in [Markdown](/writing/usemarkdown.md) syntax. This simple markup is automatically interpreted by gitlist and gitbooks. While it is human readable, it is also easy to transfer into html (like for the labdocs website), LaTex (as for the labdocs pdf file) or other formats.

I suggest a standardised naming scheme for Markdown files using `use<tool>.md` for usage references or options, `about<tool>.md` for extended information and explanation, `setup<tool>.md` for infos on installation and configuration.

The files should be placed in the existing folder structure within labdocs and referenced in the SUMMARY.md file, to appear in the labdocs website.

Additional code files, e.g. R-functions, should be uploaded under a self-explanatory name, e.g. `colortools.r` and, if complexity requires it, be accompanied by a documentation file e.g. `usecolortools.md`. **Additionally, put comments in the code file !**


Just as a reminder, this  is how you edit content of the labdocs:

- Clone or fetch the current version of labdocs to your local computer.
- Modify (and preview) the files in markdown. For preview of Markdown files, you can use one of the many Markdown editors, e.g. MarkdownPad, RStudio or the [gitbook editor](https://github.com/GitbookIO/editor). The latter is probably most convenient since it allows you to compile your own labdocs website/document on your computer.
- Register the changes to git using `git add` and `git commit`.
- Push your changes to the workstation using `git push origin master`.

