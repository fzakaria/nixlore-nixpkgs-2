From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/security/wrappers: simplifications and a fix for #98863"
Date: Thu, 24 Aug 2023 06:35:48 +0000
Message-ID: <251095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251095
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#199599

Reported breakage with AppArmor. Reverting temporarily until the issue is addressed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251095
base-commit: 64d0bc674f61e3ca5601a9da9f8aa087ea702353
