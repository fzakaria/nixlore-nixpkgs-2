From: "mschneiderwng" <mschneiderwng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-cola: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
Date: Tue, 06 Oct 2020 05:59:13 +0000
Message-ID: <99696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99696
X-GitHub-Login: mschneiderwng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
running `git-cola` results in the error
`qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""`

**To Reproduce**
1. try to start git-cola


**Notify maintainers**
@bobvanderlinden 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 21.03pre244932.84d74ae9c9c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244932.84d74ae9c9c"`
 - channels(mschneider): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99696
