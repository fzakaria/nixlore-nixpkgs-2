From: "lbssousa" <lbssousa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs: desktop icon not shown in GNOME
Date: Mon, 14 Jun 2021 12:38:58 +0000
Message-ID: <126833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126833
X-GitHub-Login: lbssousa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've installed `vscode-fhs` package from nixpkgs and noticed its desktop icon is not shown in GNOME desktop. See screenshot below.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `vscode-fhs`
2. Open GNOME dash
3. Search for "visual studio code"

**Expected behavior**
VSCode icon should appear correctly

**Screenshots**
![image](https://user-images.githubusercontent.com/1277917/121892532-4748ba80-ccf3-11eb-9aa6-ee08c7bf38d4.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@eadwu  @Synthetica9

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.11.20210610.432fc2d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

<!--
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
-->

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126833
