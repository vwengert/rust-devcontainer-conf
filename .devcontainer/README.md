# Devcontainer setup

In this folder is the basic devcontainer setup needed to develop your rust project
inside a docker/podman container.

This folder can be merged using a --allow-unrelated-histories merge strategy from
<https://github.com/vwengert/rust-devcontainer-conf.git>.

To perfom that merge:

```shell
git remote add dev https://github.com/vwengert/rust-devcontainer-conf.git
git fetch dev
git merge --allow-unrelated-histories dev/main
```

The created devcontainer needs to be updated for all libraries you need for your project.
The ci.yml will then be able to run test and audit of your project.

If you need a GUI, you have to run this commmand on your local machine to allow passing the
Display to your X-Server

```shell
xhost +local:docker
```
