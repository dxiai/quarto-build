# Quarto Build Container 

Preview, Build, and publish [ quarto ](https://quarto.org) documents locally 

## Installation

build locally 

```
docker build -t quart-build .
```

download from GHCR

```
docker pull ghcr.io/dxiai/quarto-build:latest
```

## Usage 

For just building the site do

```
docker run -it --rm -v ${QUARTO_REPO}:/workspace quarto-build quarto build
```

For previewing quarto requires a port for the built in web-server.

```
docker run -it --rm -p 5481:5481 -v ${QUARTO_REPO}:/workspace quarto-build quarto preview
```

You can then access the preview via your web-browser using `http://localhost:5481`.

> **TODO**
> - [ ] hide port address 
> - [ ] expose to all hosts

For publishing the site do 

```
docker run -it --rm -v ${QUARTO_REPO}:/workspace \
                    -v ~/.gitconfig:/etc/gitconfig \
                    -v ~/.config/credentials:/etc/gitcredentials \
                    quarto-build quarto publish
```

The publishing requires access to github (or your publishing service). Therefore, 
additional information is required for quarto to work properly. 

This command has two extra parts: a gitconfig file. You may pass your main 
`.gitconfig`, but this file may contain many references to other tools (such as
`gh`). Therefore, you should keep a minimal gitconfig with the following content.

```toml
[user]
    user = Your Full Name
    email = your.mail@example.com
[credential]
    helper =
    helper = !/opt/quarto/bin/git-helper
```

The `git-helper` tool is baked into the container and is not part of quarto.

The `git-helper` tool expects a git `credentials` file at the location 
`/etc/gitcredentials`. This file is formatted as following:

```
https://username:access_token@github.com
https://username:access_token@github-enterprise.com
```



