From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Qt 6
Date: Thu, 31 Dec 2020 01:16:06 +0000
Message-ID: <108008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108008
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
A cross-platform application framework for C++

**Metadata**
* homepage URL: http://www.qt.io/
* source URL: https://download.qt.io/official_releases/qt/6.0/6.0.0/
* license: GPL, LGPL
* platforms: unix

**Rationale**
Qt 6 is the latest stable release of the popular Qt framework.
Building Qt 6 on nix is surprisingly challenging. Even a WIP PR that fleshes out some basic features (like only qtbase on Linux) would be highly useful for the nix community.

Relevant [discourse thread](https://discourse.nixos.org/t/attempting-to-build-qt6/10551).

cc @ttuegel @qknight @periklis @bkchr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108008
