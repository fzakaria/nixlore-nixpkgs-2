From: "ksiezak" <ksiezak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Radicale DecSync
Date: Sat, 29 May 2021 15:55:42 +0000
Message-ID: <124881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124881
X-GitHub-Login: ksiezak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Radicale DecSync is an Radicale storage plugin which adds synchronization of contacts and calendars using DecSync. This allows you to use DecSync on any CalDAV/CardDAV compatible client like Thunderbird.

**Metadata**

* homepage URL: https://github.com/39aldo39/Radicale-DecSync
* source URL: https://github.com/39aldo39/Radicale-DecSync
* license: gpl3
* platforms: linux
-----
It is a package from PyPI, so after making nixpkg for it, one should patch nixpkg and service for radicale, with option to add DecSync as storage plugin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124881
