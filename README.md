# Scripts

Various scripts for various tasks and projects

## Scripts

- `sasd-init` — Bootstrap a [Spec-as-Source Development](https://github.com/zenflow/spec-as-source-development) project: new Git repo with the SASD and Ponytail skills, AGENTS.md, a starter README, and VS Code opened.

## Installing

Clone the repo, then run the installer to add `bin/` to your PATH:

```powershell
git clone https://github.com/zenflow/scripts $HOME\scripts
& $HOME\scripts\install.ps1
```

```bash
git clone https://github.com/zenflow/scripts ~/scripts
bash ~/scripts/install.sh
```

Open a new terminal, then run any script by name, e.g. `sasd-init my-app`. 

To update the scripts, run `git pull` in the repo.