From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] notmuch: move gmime==3 constraint into the package
Date: Fri, 07 Apr 2023 06:57:38 +0000
Message-ID: <225110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a top-level/all-packages.nix override to select the version is confusing, and circumvents user overlays.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225110
base-commit: 671d22f41fdf1f246e35f3e705c581cc87a34b71
