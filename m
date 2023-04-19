From: "genesis" <camillemondon@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zotero-dev: init at 7.0.0-096a3c5f2
Date: Wed, 19 Apr 2023 12:11:51 +0000
Message-ID: <227053.patch.2635a97aacc7@nixpkgs.nixlore.dev>
In-Reply-To: <227053@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053/commits/2635a97aacc7eb74566022d7ca5d8cb82b7218e8
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/zotero-dev/default.nix             |   424 +
 .../office/zotero-dev/fetchxul.patch          |   142 +
 .../office/zotero-dev/pdfjs-lock.json         | 23146 ++++++++++++++++
 .../office/zotero-dev/translator-lock.json    |  3086 ++
 pkgs/top-level/all-packages.nix               |     2 +
 5 files changed, 26800 insertions(+)
 create mode 100644 pkgs/applications/office/zotero-dev/default.nix
 create mode 100644 pkgs/applications/office/zotero-dev/fetchxul.patch
 create mode 100644 pkgs/applications/office/zotero-dev/pdfjs-lock.json
 create mode 100644 pkgs/applications/office/zotero-dev/translator-lock.json

[nixlore: this patch is 1008339 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
diff --git a/pkgs/applications/office/zotero-dev/fetchxul.patch b/pkgs/applications/office/zotero-dev/fetchxul.patch
diff --git a/pkgs/applications/office/zotero-dev/pdfjs-lock.json b/pkgs/applications/office/zotero-dev/pdfjs-lock.json
diff --git a/pkgs/applications/office/zotero-dev/translator-lock.json b/pkgs/applications/office/zotero-dev/translator-lock.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2635a97aacc7eb74566022d7ca5d8cb82b7218e8.patch
