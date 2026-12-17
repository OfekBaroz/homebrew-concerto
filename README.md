# Concerto for Homebrew

Concerto is like Git for music projects. It saves versions of a song, lets you try ideas without risk, and brings
in your collaborators' work. It works with Logic Pro 12.4 and 13, on macOS.

Concerto is in **alpha**. Builds here are for the alpha test group.

## Install

```bash
brew install ofekbaroz/concerto/concerto
```

Then `concerto --help` lists the commands.

The first time Concerto opens a song in Logic, macOS asks whether your terminal may control Logic Pro. Choose
**Allow**. Concerto needs it to reopen the project after a command changes it.

## Update and uninstall

```bash
brew upgrade concerto
brew uninstall concerto
```
