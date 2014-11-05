To get gollum running on Linux, follow the [installation guide on GitHub](https://github.com/gollum/gollum/wiki/Installation). 

## work with gollum

Edits are automatically commited to the underlying git repository (as user `gollum`) and ~~automatically~~ manually pushed to multiple back-up remotes ~~(via a `post-commit` [hook](http://git-scm.com/docs/githooks))~~ (automation not working due to [this issue](https://github.com/gollum/gollum/issues/69)). One of these is available for lab members to clone from: 

    git clone gollum@162.38.184.118:~/labdocs.wiki.git

If you get your local copy of the lab wiki, you can access it when travelling or working offline.  

## run locally on your computer

Unfortunately, gollum is incompatible with windows and will only run on decent operating systems. Thus, after cloning the wiki to your own computer, you can run it with invoking `gollum` in your labdocs directory. It will then be accessible through your webbrowser under `localhost:4567`. 

## startup as background process on the workstation

For the shared use, the wiki is set up to run on the workstation as a background `screen`. This must be performed each time the workstation is rebooted. 

 
    sudo su gollum
    cd ~/labdocs
    screen -dmS wiki gollum --mathjax --base-path wiki
    exit

for checking all screens open in the background: `screen -ls`

for reconnecting to the wiki: `screen -r wiki`

leaving the wiki running and returning to the shell: `Ctrl` + `A` and `D`

closing the background screen: `Ctrl` + `C`

*Bug solved:* [A service called avahi is keeping gollum from using the resources](https://github.com/gollum/gollum/issues/177). Once terminated, Gollum runs much faster. Has to be done after every reboot!


## Details

The labdocs wiki is served by the gollums integrated Sinatra webserver to `localhost:4567` which means, it is available from anywhere within the ISEM network and via VPN by navigating in the browser to `http://162.38.184.118:4567`. The university firewall blocks all ports on that IP to the outside world. For access from outside the university, we can use the VPN access at ISEM which allows adressing port 80 on our workstation (i.e. the port for regular http websites). Thus, the gollum wiki is forwarded to `http://162.38.184.118/wiki` using apache2 mod_proxy. The http.conf of the apache server contains: 

    <VirtualHost *:80>
        ServerAdmin florian.schneider@univ-montp2.fr
        ServerName 162.38.184.118
        ProxyPreserveHost On
    
        # setup the proxy
        <Proxy *>
            Order allow,deny
            Allow from all
        </Proxy>
        ProxyPass /wiki http://localhost:4567/wiki
        ProxyPassReverse /wiki http://localhost:4567/wiki
    </VirtualHost>



