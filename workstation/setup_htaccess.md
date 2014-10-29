# Apache webserver

Gitlist and the Labdocs website are run by an apache webserver, which means, in the first place it is a public website accessible from anywhere on the internet through http://162.38.184.118/gitlist and http://162.38.184.118/labdocs.
More general, apache delivers the content of the folder `/var/www/` to the web under the fixed adress http://162.38.184.118/.
Anything placed in that folder will be interpreted as web content.


There are several methods to constrain the visibility of these websites.

## University Firewall

As described in the security concept, visibility of the webserver is constrained by the University firewall to the IP range 162.38.184.1 -- 162.38.184.255 as well as computers logged in via VPN. To change this, ask Yannik Frontera of the ISEM IT desk.

## .htaccess

The simplest server-side method to constrain the visibility on the internet. A file called .htaccess placed in the directory we want to protect.

First, create such a file, if it doesn't already exist. Then for instance put the following lines in:

	Order Allow,Deny
	Allow from 162.38.184

This would disallow all visitors, except the ones from the IP range 162.38.184.1 -- 162.38.184.255, which would mean the entire equipe EEC.

## password protection

### `.htpasswd`
Much more flexible is the definition of an additional password vault in a file called `.htpasswd`.

It can be created easily by navigating to the directory to protect (here `/var/www/`) and typing

	[kefi@kefi118 ~]:/var/www/$ 	sudo htpasswd -c .htpasswd user1
	New password:
	Re-type new password:
	Adding password for user user1

You need sudo rights, of course. Then you will be asked for the new password for user1. Add a second user

	[kefi@kefi118 ~]:/var/www/gitlist$ 		sudo htpasswd .htpasswd user1

The same prompt **without the -c option**!
Delete a user by typing

	[kefi@kefi118 ~]:/var/www/gitlist$ 		sudo htpasswd .htpasswd -D user1

### `.htaccess`

The htaccess file redirects the requests of visitors and asks for the password. It needs to contain the following

	AuthType Basic
	AuthName "Internal content. Please authenticate!"
	AuthUserFile /var/www/.htpasswd
	AuthGroupFile None
	Require valid-user
	

### restart apache2 webserver

    /etc/init.d/apache2 restart


### links

[german tutorial on htaccess and htpassword](http://www.hackerboard.de/security-allgemein/38122-tutorial-htaccess-und-htpasswd.html)
