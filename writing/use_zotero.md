How to use ZOTERO
=================

Zotero is a great bibliography tool. It is embedded as an add-on into your local browser (perfect with Mozilla Firefox) and into your text editor MS Word or Libre/OpenOffice) and allows you to … 
- 	embed citations while you are writing and create a bibliographic list instantaneously
- 	extract reference parameters from the internet (with one click)
- 	organize your references with a folder structure and/or thematic tags and keywords
- 	link your references with the pdf-file on your hard-drive or in the internet
-	import and export libraries from / to Endnote and other Ref-Software
- 	syncing your library to an online storage, accessible from multiple computers. 

Most LaTeX users are unhappy with the native integration of BibTex in Zotero. With little effort, you can teach Zotero how to auto-generate a BibTex Library and set your preferred style for the BibTex Key. 

The [ZOTERO user guide](https://www.zotero.org/support/start) provides a lot of information on how to use ZOTERO. 

I will try to provide instructions how ZOTERO can be installed and set up to do all these things. 

## Setting up the library

### Install ZOTERO

Visit [zotero.org](https://www.zotero.org/) and click on “download now". I recommend the Zotero Browser plugin, since it is always at hand when needed and allows to be equiped with additional plug-ins. It comes with all functionality of the standalone Desktop program but is almost invisible, when not in use. Only a small Icon will appear on the bottom right of your browser window. A short introduction is given in the [ZOTERO quick start guide](http://www.zotero.org/support/quick_start_guide).

### Language Settings

Zotero recognizes the menu language of your browser and uses it by default for the citation styles. For german browser set-up and use of Zotero in MS Word, this results in citations like (Brose u.a. 2008) or (Yodzis und Innes 1992).  
To change this hidden setting, you need to go to the config files of your browser. I can only provide this fix for Firefox here, since this is what I use: type “about:config” into the URL Field of Firefox and then “Zotero” into the appearing filter field. At the line “extensions.zotero.export.bibliographyLocale”, change the blank default value to “en-US” (by double clicking). 
Done! Now, your citations will be (Brose et al. 2008) or (Yodzis and Innes 1992).  

### Import of existing libraries

#### Import from Endnote
First, change the citation-style in EndNote to “RefMan (RIS) Export”. This style may be hidden but you can select it in the style manager. Then use the Endnote export-feature (File/Export…) to create a txt file. Then go to Zotero and use the Import-feature ( / Import) to open your txt file. 

#### Import from other Reference Software
The probably cleanest way is to export to the quite universal BibTex Format, that most Programms for Referencing should support. Zotero allows you to import this file easily with the Settings/Import wizzard. 

### Add references to your library
If you visit a website containing a valid reference dataset, a small symbol of a letter will appear in your location bar. Just click on this symbol and the reference will appear in your Zotero Library.
If you have several valid datasets present, like after a search in Google Scholar, you will find a book symbol. Klicking on it will allow you to choose all the references that you want to import to your library. Depending on the settings of your Zotero, this might also attach a pdf or the link to the document on the internet to your library. 
For further information about importing datasets to your library and managing your library visit the ZOTERO quick start guide.

### Adding Reference styles
Adding the reference style that you require for your actual submission could not be easier with ZOTERO. Practically all styles are collected on [the style Repository](https://www.zotero.org/styles). Just go there and pick what you need. You can get a neat preview of the style by rolling over the link. By klicking on it, you will be asked if the style should be installed to your ZOTERO. 

### Syncing or backing-up your Library
#### Using cloud storage
You can chose the directory where Zotero stores your library and pdfs. You might think that putting it in a directory synced with Dropbox or a similar service might be a good idea to keep it up to date on all your computers. Well, don't do that, since Zotero is not very good at solving conflicts, which certainly will occur, if you use it frequently on several computers.
Instead, you should use WebDAV protocol.


#### Using built-in ZOTERO cloud

Zotero Sync allows you to backup and sync your library via an online server. 


## Using ZOTERO in your word processor

So far, we discussed the library-side of ZOTERO, running now perfectly within your web-browser or as standalone client. To put ZOTERO to use, you now need to set up your word-processing or typesetting (LaTeX) software. 

### Install the Add-in for MS Word or Libre/OpenOffice
Install the [Zotero Word-Processor Plug-In](https://www.zotero.org/support/word_processor_plugin_installation) for your preferred Word-Processor. Plug-ins for Microsoft Word and Libre/Open Office are provided. After installation and re-start of the word-processor, the Zotero tools will appear under Add-Ins in the Word toolbar.

### Cite while you write
Once you installed the word processor plugin, you will discover a new set of icons in your toolbar. You should visit the [ZOTERO documentation site](https://www.zotero.org/support/word_processor_plugin_usage) for a quick intro. 

## Export ZOTERO to BibTex

It took me quite a while to find a good solution for the use of ZOTERO with LaTeX. The problem was that you could not tell ZOTERO, how the keys (the short ID-names of your references) for the use in LaTex are generated, when you exported a BibTex library. Further, you could not update the library automatically on the fly.  
But of course, somebody solved this: [Robin Wilson](http://www.rtwilson.com/academic/autozotbib) provides an excellent plug-in for Firefox and the Standalone ZOTERO. You just need to install his extension in the Browser and add a modified export style to your Zotero translators directory. He provides an excellent how-to on his web site. 

### Using Bibtex for LaTeX

### Using Bibtex for Markdown

