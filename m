From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: alarm-clock-applet
Date: Wed, 26 Apr 2023 12:24:39 +0000
Message-ID: <228316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228316
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package alarm clock applet has been removed via #177921 for reasons of being unmaintained and using components of the deprecated gnome2 stack.

however the package has a new maintainer a of january 2023. and it has been ported to Gtk 3

this information and the code can be found on https://alarm-clock-applet.github.io/

the source-distribution goes under the name `alarm-clock` now. it is to be discussed wheter the new nix derivation should match that new name or keep the old name `alarm-clock-applet`

**Metadata**

* homepage URL: https://alarm-clock-applet.github.io/
* source URL: https://github.com/alarm-clock-applet/alarm-clock/archive/refs/tags/0.4.1.tar.gz
* license:  gpl2+
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228316
