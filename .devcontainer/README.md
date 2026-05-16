# Devcontainer setup

In this folder is the basic devcontainer setup needed to develop your rust project
inside a docker/podman container.

This folder can be merged using a --allow-unrelated-histories merge strategy from
https://github.com/vwengert/rust-devcontainer-conf.git.

To perfom that merge:


```shell
git remote add devcontainer https://github.com/vwengert/rust-devcontainer-conf.git
git fetch devcontainer
git merge --allow-unrelated-histories devcontainer/main
```

The created devcontainer will have all libraries to create a gui on linux. To allow
the gui to run you need to allow it on your host machine with:

```shell
xhost +local:docker
``` 
