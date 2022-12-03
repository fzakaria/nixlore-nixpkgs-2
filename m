From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.vadimcn.vscode-lldb: update.sh fails
Date: Sat, 03 Dec 2022 16:20:28 +0000
Message-ID: <204311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204311
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
1. run pkgs/applications/editors/vscode/extensions/vscode-lldb/update.sh

You get the error: error: getting status of '/media/external-data/Code/nixpkgs/pkgs/development/node-packages/node-env.nix': No such file or directory

### Expected behavior
Successful execution

### Notify maintainers
@nigelgbanks

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 23.05 (Stoat), 23.05.20221127.a115bb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(anselmschueler): `""`
 - nixpkgs: `/nix/store/n0f21zpy9w90sa9v75iwx6fmk897z3nw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204311
