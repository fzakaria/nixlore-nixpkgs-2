From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: Tuxedo Control Center
Date: Sat, 31 Jul 2021 10:33:57 +0000
Message-ID: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[Tuxedo](https://www.tuxedocomputers.com/) is a German laptop manufacturer that provides Linux-friendly laptops. Their system control is done via an app called "Tuxedo Control Center" (TCC). This open source app provides fan control settings among other things. Without this app, the Tuxedo laptops default to very noisy fan control settings. It lives on [Github](https://github.com/tuxedocomputers/tuxedo-control-center).

Besides the source, Tuxedo provides binary packages for Ubuntu and OpenSUSE.

TCC consists of:
- a set of systemd services implemented in Javascript,
- an Electron GUI application to control everything.

**Metadata**

* homepage URL: https://www.tuxedocomputers.com/en/TUXEDO-Control-Center.tuxedo
* source URL: https://github.com/tuxedocomputers/tuxedo-control-center
* license: GPL3
* platforms: Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132206
