From: "G3zz" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbeaver support for darwin
Date: Thu, 24 Sep 2020 09:26:43 +0000
Message-ID: <98631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98631
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
dbeaver-ce does not support nix-darwin

**To Reproduce**
Steps to reproduce the behavior:
1. OS Catalina machine using nix-darwin
2. `nix-env -iA nixos.dbeaver`
3. System not supported

**Expected behavior**
Installs as expected

**Screenshots**
N.A.

**Additional context**
The dbeaver website has download links for Mac.

**Notify maintainers**
@jojosch 

**Metadata**
```bash
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(user.name): `"darwin, nixpkgs-21.03pre243895.72b9660dc18"`
 - channels(root): `"darwin, nixpkgs-21.03pre243895.72b9660dc18"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98631
