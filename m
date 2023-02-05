From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python310Packages.elementpath: 3.0.2 -> 4.0.1"
Date: Sun, 05 Feb 2023 06:28:49 +0000
Message-ID: <214693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214693
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks basically every reverse dependency.

Reverts NixOS/nixpkgs#214558

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214693
base-commit: 1201dd5a5e329272ebb0f7f62308a07af6cbd95b
