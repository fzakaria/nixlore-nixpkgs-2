From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] listmonk: init at 2.2.0
Date: Fri, 05 Aug 2022 22:43:35 +0000
Message-ID: <185320.patch.b6fcfe826ce8@nixpkgs.nixlore.dev>
In-Reply-To: <185320@nixpkgs.nixlore.dev>
References: <185320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185320/commits/b6fcfe826ce875696066b68649b88d8e9467686c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/listmonk/default.nix  |    55 +
 pkgs/servers/mail/listmonk/frontend.nix |    32 +
 pkgs/servers/mail/listmonk/package.json |    46 +
 pkgs/servers/mail/listmonk/stuffbin.nix |    25 +
 pkgs/servers/mail/listmonk/yarn.lock    | 10337 ++++++++++++++++++++
 pkgs/servers/mail/listmonk/yarn.nix     | 11085 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |     2 +
 7 files changed, 21582 insertions(+)
 create mode 100644 pkgs/servers/mail/listmonk/default.nix
 create mode 100644 pkgs/servers/mail/listmonk/frontend.nix
 create mode 100644 pkgs/servers/mail/listmonk/package.json
 create mode 100644 pkgs/servers/mail/listmonk/stuffbin.nix
 create mode 100644 pkgs/servers/mail/listmonk/yarn.lock
 create mode 100644 pkgs/servers/mail/listmonk/yarn.nix

[nixlore: this patch is 957389 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
diff --git a/pkgs/servers/mail/listmonk/frontend.nix b/pkgs/servers/mail/listmonk/frontend.nix
diff --git a/pkgs/servers/mail/listmonk/package.json b/pkgs/servers/mail/listmonk/package.json
diff --git a/pkgs/servers/mail/listmonk/stuffbin.nix b/pkgs/servers/mail/listmonk/stuffbin.nix
diff --git a/pkgs/servers/mail/listmonk/yarn.lock b/pkgs/servers/mail/listmonk/yarn.lock
diff --git a/pkgs/servers/mail/listmonk/yarn.nix b/pkgs/servers/mail/listmonk/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b6fcfe826ce875696066b68649b88d8e9467686c.patch
