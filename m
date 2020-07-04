From: "MetaDark" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caprine: init at 2.48.0
Date: Sat, 04 Jul 2020 19:02:32 +0000
Message-ID: <92289.patch.40abb8f8c5fd@nixpkgs.nixlore.dev>
In-Reply-To: <92289@nixpkgs.nixlore.dev>
References: <92289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92289/commits/40abb8f8c5fd7af410a0ff1eb4d5342c30bf7a7c
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/caprine/default.nix    |    53 +
 .../instant-messengers/caprine/generate.sh    |    10 +
 .../caprine/node-composition.nix              |    17 +
 .../caprine/node-packages.json                |     3 +
 .../caprine/node-packages.nix                 | 10241 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     4 +
 6 files changed, 10328 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/caprine/default.nix
 create mode 100755 pkgs/applications/networking/instant-messengers/caprine/generate.sh
 create mode 100644 pkgs/applications/networking/instant-messengers/caprine/node-composition.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/caprine/node-packages.json
 create mode 100644 pkgs/applications/networking/instant-messengers/caprine/node-packages.nix

[nixlore: this patch is 391404 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/instant-messengers/caprine/default.nix b/pkgs/applications/networking/instant-messengers/caprine/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/caprine/generate.sh b/pkgs/applications/networking/instant-messengers/caprine/generate.sh
diff --git a/pkgs/applications/networking/instant-messengers/caprine/node-composition.nix b/pkgs/applications/networking/instant-messengers/caprine/node-composition.nix
diff --git a/pkgs/applications/networking/instant-messengers/caprine/node-packages.json b/pkgs/applications/networking/instant-messengers/caprine/node-packages.json
diff --git a/pkgs/applications/networking/instant-messengers/caprine/node-packages.nix b/pkgs/applications/networking/instant-messengers/caprine/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/40abb8f8c5fd7af410a0ff1eb4d5342c30bf7a7c.patch
