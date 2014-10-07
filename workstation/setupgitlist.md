Setting up a gitList for repository visualisation
=================================================

## gitList

I followed [this installation manual](
http://www.sitepoint.com/installing-gitlist-for-local-repos/):

 - Install git, apache & php

       sudo apt-get update
       sudo apt-get install php5 apache2 git

### apache & python



- restart apache server

   	$ sudo /etc/init.d/apache2 restart

#### Access control
You need to make sure that apache allows the regulation of access directives in files called `.htaccess` that are placed in the directory it applies to. This is enabled in the file `000-default` on the server.

	cd /etc/apache2/sites-enabled/
	sudo vi 000-default

The argument `AllowOverride` needs to be edited to `All`

	<Directory /var/www/>
		Options Indexes FollowSymLinks MultiViews
		AllowOverride None
		Order allow,deny
		allow from all
	</Directory>

Now you can specify `.htaccess` in the apache home folder.

http://de.selfhtml.org/servercgi/server/htaccess.htm



### Customize the look of *gitList*

<!--
#### Customize Math interpretation

I tried some things to make use of MathJax within gitlist, but there are some issues. Apparently, html, markdown and Mathjax do not work well together.

This is what I tried so far,  but for some reason, the equations are broken:

For viewing math on websites, MathJax is the best option by far. It interprets LaTeX math syntax and transfers it via Javascript into beautiful equations.

To embed this in gitlist, the Mathjax script must be copied into the file `var/www/gitlist/views/layout.twig`, which is a snippet of html code that is used by gitlist to build the html pages.

To do that open the file with writing permissions (sudo) using vi editor

    cd /var/www/gitlist/views/
    sudo vi layout.twig

and add the following inside `<head> </head>`

    <script type="text/x-mathjax-config">
      MathJax.Hub.Config({tex2jax: {inlineMath: [['$','$'], ['\\(','\\)']]}});
    </script>
    <script type="text/javascript"
      src="http://cdn.mathjax.org/mathjax/latest/MathJax.js?config=TeX-AMS-MML_HTMLorMML">
    </script>

Now, gitlist is able to view math written in LaTeX style, inline between `$ ... $` signs or as an own paragraph between `$$ ... $$`.

Be aware of differences in the treatment of math for LaTeX and math for html via MathJax, however:
http://docs.mathjax.org/en/latest/tex.html#tex-support

-->

#### Customize the content of the header bar.

#### Customize the style of text and other elements.
*gitList* is using TwitterBootstrap to make an automated static representation of the repositories. This is making use of `less`, an automated generator for cascading style sheets (css, tells the browser how to visualise certain elements of the website). The less files are stored in `var/www/gitlist/web/less/`. The created `.css` file is stored in `var/www/gitlist/web/css`. So, after the installation of less (see below), the procedure for customization of style is
 - find the `.less`-file that contains the element of question. For default text styles (headers, standard text, links) this should be `type.less`. For styles of inline code and code blocks this should be `code.less`.
 - Modify the files. You need admin rights to do this, since the whole folder `www` is owned by the apache user `www-data`. So from the terminal call `sudo gedit filename.less`.
 - update the `.css` file. In `var/www/gitlist/web/` you can just run `sudo make`, which executes the Makefile containing the proper prompt.


##### install *less*
As prerequisites for the customization, *less* needs to be properly installed in version 1.3.0

The installer for *less* is [node package modules, *npm*](https://npmjs.org/). So we have to install that first, as a package of *node.js*. It is a bit tricky in Ubuntu. I followed [this HowTo](https://github.com/joyent/node/wiki/Installing-Node.js-via-package-manager#ubuntu):

First,ensure that *python*, *g++* and *make* are installed.

```
sudo apt-get update
sudo apt-get install -y python-software-properties python g++ make
```

Next, select a repository for nodejs which comes equiped with *npm*, and install.

```
sudo add-apt-repository -y ppa:chris-lea/node.js
sudo apt-get update
sudo apt-get install nodejs
```

However, **we don't want to install the recent version of *less*!** Since some major changes made it incompatible with the `mixins.less` file delivered with [gitList](https://github.com/klaussilveira/gitlist/issues/406), we need to select a previous version (1.3.0).

```
npm install -g less@1.3.0
```

That should install without error messages. Finally we can update our `.css` in *gitList* as described above.
