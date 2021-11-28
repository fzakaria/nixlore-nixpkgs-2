From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] influxdb2: remove unused UI dependency tracking files.
Date: Sun, 28 Nov 2021 09:44:05 +0000
Message-ID: <147679.patch.cc6af52e9bc3@nixpkgs.nixlore.dev>
In-Reply-To: <147679@nixpkgs.nixlore.dev>
References: <147679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147679/commits/cc6af52e9bc3a926578e42cf682c694fd23316ce
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nosql/influxdb2/influx-ui-package.json    |   201 -
 .../nosql/influxdb2/influx-ui-yarndeps.nix    | 13389 ----------------
 2 files changed, 13590 deletions(-)
 delete mode 100644 pkgs/servers/nosql/influxdb2/influx-ui-package.json
 delete mode 100644 pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix

[nixlore: this patch is 528473 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/nosql/influxdb2/influx-ui-package.json b/pkgs/servers/nosql/influxdb2/influx-ui-package.json
diff --git a/pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix b/pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cc6af52e9bc3a926578e42cf682c694fd23316ce.patch
