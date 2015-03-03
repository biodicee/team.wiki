To get gollum running on Linux, follow the [installation guide on GitHub](https://github.com/gollum/gollum/wiki/Installation). 

## work with gollum

Edits are automatically commited to the underlying git repository (as user `gollum`). You can clone the wiki directly to your own computer (given that you can authenticate to user gollum via ssh), by typing: 

    git clone gollum@162.38.184.118:~/labdocs.wiki.git

If you get your local copy of the lab wiki, you can access it when travelling or working offline. This also could serve as a backup if the workstation has some trouble.

## run locally on your computer

Unfortunately, due to some dependency, gollum is **incompatible with windows** and will only run on UNIX operating systems. On Linux and Mac, after cloning the wiki to your own computer, you can run it with invoking `gollum` in your labdocs directory. It will then be accessible through your webbrowser under `localhost:4567`. By default, math and file uploads are not supported. If you want to have it available, launch gollum by typing

    gollum --mathjax --allow-uploads page


## startup as background process on the workstation

For the shared use, the wiki is set up to run on the workstation as a background `screen`. This must be performed each time the workstation is rebooted. (**TODO!**: set-up autostart service) as user 'gollum'. Thus, log-in to the workstation using `ssh gollum@162.38.184.118` and type
 
    cd ~/labdocs.wiki.git
    screen -dmS wiki gollum --mathjax --base-path wiki --allow-uploads page
    exit

To see a list of all screens open in the background: `screen -ls`. To return to the screen running the wiki type `screen -r wiki`, where you can shut down the wiki and the screen by hitting  `Ctrl` + `C` and then `Y`. 

*Bug solved:* [A service called avahi is keeping gollum from using the resources](https://github.com/gollum/gollum/issues/177). Once terminated, Gollum runs much faster. Has to be done after each reboot!


## Details

The labdocs wiki is served by the gollums integrated Sinatra webserver to `localhost:4567` which means, it is available from anywhere within the ISEM network and via VPN by navigating in the browser to `http://162.38.184.118:4567`. The university firewall blocks all ports on that IP to the outside world. For access from outside the university, we can use the VPN access at ISEM which allows adressing port 80 on our workstation (i.e. the port for regular http websites). Thus, the gollum wiki is forwarded to `http://162.38.184.118/wiki` using apache2 mod_proxy. The httpd.conf of the apache server contains: 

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

This can be modifies calling the file in the terminal based editor nano

```bash
sudo nano /etc/apache2/httpd.conf
```

