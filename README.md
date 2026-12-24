# Concerto for Homebrew

Concerto is like Git for music projects. It saves versions of a song, lets you try ideas without risk, and brings
in your collaborators' work. It works with Logic Pro 12.4 and 13, on macOS.

Concerto is in **alpha**. Builds here are for the alpha test group.

## Install

```bash
brew install ofekbaroz/concerto/concerto
```

Then `concerto app` puts Concerto in the menu bar (macOS 14 or later), and `concerto --help` lists the commands.

The first time Concerto opens a song in Logic, macOS asks whether your terminal may control Logic Pro. Choose
**Allow**. Concerto needs it to reopen the project after a command changes it.

## Update and uninstall

```bash
brew upgrade concerto && concerto app
brew uninstall concerto
```

If you set up the menu bar app, quit it and move Concerto to the Trash from Applications.

## On a server

Each release also has a Linux x86_64 build, for `concerto serve` on Ubuntu 22.04 or later:
`concerto-<version>-x86_64-unknown-linux-gnu.tar.gz`, with the binary at its root, and `SHA256SUMS` to check it.
