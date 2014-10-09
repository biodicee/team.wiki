To get gollum running on Linux, follow the [installation guide on GitHub](https://github.com/gollum/gollum/wiki/Installation). 

## work with gollum

The labdocs wiki is served by the gollums integrated Sinatra webserver to `localhost:4567` which means, it is available from anywhere within the ISEM network and via VPN by navigating in the browser to `http://162.38.184.118:4567`.

Edits are automatically commited to the underlying git repository (as user `gollum`) and automatically pushed to multiple back-up remotes. 


## run locally on your computer

Unfortunately, gollum is incompatible with windows and will only run on decent operating systems. Thus, after cloning the wiki to your own computer, you can run i

## startup as background process on the workstation

to start it as a background `screen` on the workstation
    
    sudo su gollum
    cd ~/labdocs
    screen -dmS wiki gollum
    exit

for checking all screens open in the background: `screen -ls`

for reconnecting to the wiki: `screen -r wiki`

leaving the wiki running and returning to the shell: `Ctrl` + `A` and `D`

closing the background screen: `Ctrl` + `C`
