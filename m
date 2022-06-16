From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] alarm-clock-applet: remove
Date: Thu, 16 Jun 2022 20:05:43 +0000
Message-ID: <177921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177921
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last upstream update is from 2015, in 2020 it got abandoned by the
upstream maintainer.

The nixpkgs got a pending `-fno-common` fix, i.e. the package is
officially on life support.

This is unlikely to be revamped for GNOME3/GTK3, so better say goodbye.

See #39976.

@rasendubi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177921
base-commit: 21d94a6d0cbb581dc85ca076a82f7f76d22da5fa
