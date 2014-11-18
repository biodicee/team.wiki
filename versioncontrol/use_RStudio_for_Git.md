Clients for version control
===========================

As mentioned above, several tools can be used to implement version control in your daily workflow. Most conveniently, most IDEs which you use anyway when developing code (like RStudio or Eclipse), provide interfaces to git which makes version control a point-and-click adventure.

Standalone clients for windows are available:
 - [Github for Windows](https://windows.github.com/): the official client for the use of GitHub as a hosting service. But it can handle any local repository by dragging the directory onto the application window. It also can connect to remote repositories hosted elsewere (unconfirmed!). A disadvantage is that it uses a different vocabulary than the actual git (e.g. 'syncing' for pushing, pulling and fetching ).
 - [Git for Windows](https://msysgit.github.io/) (a.k.a. msysgit): A more general tool. It is limited in terms of configuration of language. It will auto-detect the system language and translage most of the git promts into your language (add, commit, push, branch), which is really, really annoying. It can be fixed though (see google). 

## Using RStudio for Version Control

So, to get the recent version of the project repository, there are two ways: 'Pro mode' using RStudio, (or 'Nerd Mode' using the command line). I will explain the first one here.

Using RStudio to do that is very convenient, because it knows the Markdown syntax *and* provides a git commit tool.

### Clone

The only thing you need to do manually is to clone the repository. Open the git shell on your desktop and navigate to the directory where you want to have it placed. (with   `cd`   just as in linux)
then you type

    git clone git@162.38.184.118:~/repos/<nameofrepo>.git

Now you can create a new project in RStudio that is linked to this directory. This is easy via the button 'Project'/'Create Project' opens a pop up window where you select 'Existing Directory'.Just select the directory you just cloned. Now you are able to use RStudios Version control tools.

Actually, RStudio can do all in one step as well by creating a new Project and chose create project from 'Version Control'. Then you chose 'git' and enter the ssh path of the repository you want to clone (you get that on GitHub in the sidebar of your repository).


### Pull

You do not need that right after cloning, but the next time you work on the project you must check out if the working copy on your computer is in sync with the repository on the workstation. Usually you should be able to click on the little button 'Pull' on the top right of the Commit Window.

However, there is a bug that in cases where the repository was created or cloned from the command line, RStudio does not allow pushing and pulling to and from the workstation, apparently. The buttons just appears grey. In that case, you can do it manually by typing in the R Console within RStudio:

    system("git pull origin master")

Then, to fix the button for the next pull, you can do

    system("git push -u origin master")

That [fixes the git setting that allows pushing and pulling through RStudio](https://support.rstudio.com/hc/communities/public/questions/200640128-It-seems-that-if-git-remote-was-specified-at-the-command-line-that-it-s-not-reflected-in-the-RStudio-UI?locale=en-us).

### Work

Now you can work on the files.
If you like to work on the labdocs or another text document, RStudio even provides a Quick Reference page for Markdown if you click on the little MD button above your code panel.

You can make changes as you like.

### Add/Stage & Commit

At any time, even if you are not done with the entire review yet, you can commit your intermediate progress. You find a panel Git on top the upper right frame of RStudio, where you can click on the Button 'Commit' or you go through Tools/Version Control/Commits in the menu.

here you see all the files that were changed. You can stage them for the next commit by checking the boxes (which moves the little M for modified to the left). If you have selected all relevant files, just type a Commit message in the field on the right and click 'Commit'. You will get a report popping up that might include some silent warnings, but that is nothing to worry about.

### Push

The final step would be to push the repository back to the workstation. Usually you should be able to click on the little button 'Push' on the top right of the commit Window. But, as above, I encountered a bug here from time to time. Manually, you can fix it by typing in the R console:

    system("git push -u origin master")

