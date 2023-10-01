From: "thinkrapido" <thinkrapido@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: insync: sync does not work due to problem regarding /etc/mtab
Date: Sun, 01 Oct 2023 08:33:46 +0000
Message-ID: <258359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258359
X-GitHub-Login: thinkrapido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing and connecting to remote Drive, the syncing is prevented.

![image](https://github.com/NixOS/nixpkgs/assets/1568087/df83e64b-7d36-48e4-8d9a-3e39a8e76537)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.3881.5cfafa12d573`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(jbc): `"home-manager-23.05.tar.gz"`
 - channels(root): `"home-manager, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
insync version: 3.8.6.50504

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258359
