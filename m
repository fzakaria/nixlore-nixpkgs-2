From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm-kcm allows you to install themes which cannot work
Date: Tue, 29 Sep 2020 07:13:01 +0000
Message-ID: <99070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99070
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Further to https://github.com/NixOS/nixpkgs/issues/98997 - `sddm-kcm` gives you an option to install login themes, but we need the themes to be handled declaratively in order to work.

Ideally we disable the "install theme" button or show some notification.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99070
