The wiki
========

## website

The website is available under the URL [http://162.38.184.118/wiki/](http://162.38.184.118/wiki/), and can only be accessed from the university network or if logged in via a VPN. It is automatically generated using [gollum](https://github.com/gollum/gollum) from a directory containing loose text files and a table of contents (in the file SIDEBAR.md) put under version control using git. 

## contribute (simple)

You can edit any file in the wiki and add new ones using the menu on top. Please follow these guidelines:

- All documents should be written in valid [[ Markdown | writing/use_markdown ]] syntax. While this syntax is human readable, it is also easy to transfer into html (like for the wiki), LaTex or other formats.
- The files should be placed in the existing folder structure within the wiki and referenced in the SIDEBAR.md file. 
- When creating new files, give them meaningful filenames!

## contribute (advanced)

The web interface is limited in some regards, because you can't

- add figures or other assets (videos, pdf files, etc.)
- move files into another directory
- edit files that are broken
- commit under your own name

Adding or moving files can be achieved in two ways. In any case, you will have to be registered for ssh to the user gollum on the workstation, i.e. your a public key is appended to gollums `.ssh/authorized_keys`, which can be done by anyone who already is authorized. 

- **access the filesystem of the wiki by connecting via ssh.** This can be done in the terminal *or* by using a graphical client like Filezilla *or* by setting the wiki directory as a network drive on your computer (Linux only). 

- **clone the wiki to your own computer.** This can be done by opening a terminal, navigate to the directory where you want to have your copy and type
  
        git clone gollum@162.38.184.118:~/labdocs.wiki.git
  
  ~~Technically, this clones the wiki from it's bare counterpart on the workstation (**Note:** The mirror is not automatically up to date since [post update hooks are not working from gollum web interface](https://github.com/gollum/gollum/issues/69). We have to implement [this tweak](https://github.com/gollum/gollum-lib/issues/12) first!)~~  
  After you edited the content (e.g. using a Text/Markdown editor or adding files), and commited it to the git repository, you can push the edits back to the Mirror using 
   
        git push origin master
   
   ~~(For the same reason as above, the edits will not immediately be reflected in the wiki !!! you will have to log-in to user gollum via `ssh gollum@162.38.184.118` and go to the wiki `cd ~/labdocs` and pull changes from the mirror `git pull home master`)~~   

