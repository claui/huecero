# Contributing to huecero

## Setting up huecero for development

To set up huecero for development, you need
Bash and Shellcheck installed on your system.

## Generating the man page

To generate the man page, run:

```shell
sphinx-build -aqEW -b man doc/sphinx build/man
```

Note: This requires the `myst-parser` and `sphinx` Python packages
to be installed.

To open the generated man page, run:

```shell
man build/man/huecero.1
```

## Running the linter

To execute the linter, run:

```shell
shellcheck bin/* libexec/*.bash
```

### Rebuild `huecero-local` for Arch Linux packaging tests

From a clean Git working tree, run:

```bash
(
  set -ex
  git add -p -- contrib/archlinux/huecero-local/PKGBUILD
  rm -fv contrib/archlinux/huecero-local/*.tar.zst
  env -C contrib/archlinux/huecero-local makepkg -cfs
  git checkout -- contrib/archlinux/huecero-local/PKGBUILD
  namcap contrib/archlinux/huecero-local/PKGBUILD
  sudo pacman -U contrib/archlinux/huecero-local/*.tar.zst
)
```
