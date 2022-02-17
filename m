From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flake/nixosSystem: pass the final lib to eval-config.nix
Date: Thu, 17 Feb 2022 11:58:53 +0000
Message-ID: <160459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160459
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from https://github.com/NixOS/nixpkgs/pull/157056. The `makeExtensible` fix isn't strictly necessary for this but seems reasonable regardless.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160459
base-commit: 8eaf3b2c6421f3c69af4aec2e83d212546c58d93
