From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntfy: Web ui missing from binary
Date: Sun, 28 Aug 2022 19:41:54 +0000
Message-ID: <188695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188695
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The binary build by nixpkgs is missing the webui.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `ntfy serve`
2. open http://localhost:80/app
3. Empty page is returned

### Expected behavior
The web ui is build and include in the binary

### Notify maintainers

@arjan-s

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.106, NixOS, 22.11 (Raccoon), 22.11.20220824.b784c5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/store/06gmb4plrmlcmqz82xfv77pzwdaixp3h-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188695
