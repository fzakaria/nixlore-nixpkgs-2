From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "openldap: load client config from /etc, not the nix store"
Date: Thu, 21 Jul 2022 22:29:26 +0000
Message-ID: <182394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182394
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#182080

Missed the target branch, this should've gone into staging, not master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182394
base-commit: b435482234760a1e80d04d945bb9578e7132a531
