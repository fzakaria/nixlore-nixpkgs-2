From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: libetebase, in order to get etesync support for libsForQt5.kdepim-runtime
Date: Wed, 19 Jul 2023 06:51:11 +0000
Message-ID: <244286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244286
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

EteSync is a "secure, end-to-end encrypted, and privacy respecting sync for your contacts, calendars, tasks and notes."

Since GSoC 2020 KDE supports it. `kdepim-runtime` automatically detects `libetebase` if it is installed and builds the appropriate modules.

**Metadata**

* homepage URL: https://www.etesync.com/user-guide/kontact/ ("build from source" link points to a site that is gone)
* build instructions: https://web.archive.org/web/20210226064244/https://thejollyblog.tech/posts/kde/etesync-v2-kontact/
* source URL: https://github.com/etesync/libetebase
* license:  BSD-3-Clause
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244286
