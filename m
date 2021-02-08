From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre-web package and service
Date: Mon, 08 Feb 2021 19:27:24 +0000
Message-ID: <112430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112430
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Calibre-web**
Calibre-Web is a web app providing a clean interface for browsing, reading and downloading eBooks using an existing Calibre database.

It is a python package, using versionned releases, with optional dependencies to add support for GDrive, OAuth, LDAP, etc...

A NixOS specific issue for this program would be the integration with `calibre`, which requires providing a path to its converter tool in the webui.

**Metadata**

* homepage URL: https://github.com/janeczku/calibre-web
* source URL: https://github.com/janeczku/calibre-web
* license: GPLv3
* platforms: all python platforms

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112430
