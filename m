From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trash-cli miss bash/zsh completion script
Date: Thu, 02 Feb 2023 14:38:13 +0000
Message-ID: <214191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214191
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
according to <https://github.com/andreafrancia/trash-cli#install-shell-completions>, trash-cli has supported to generate shell completion script by itself. And the zsh completion script in zsh-completions has been removed because upstream had supported.

### Steps To Reproduce
Steps to reproduce the behavior:

### Expected behavior

### Screenshots

### Additional context
Add any other context about the problem here.

### Notify maintainers

@symphorien

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214191
