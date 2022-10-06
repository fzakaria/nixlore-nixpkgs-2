From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wg-quick: expose interface name in hooks
Date: Thu, 06 Oct 2022 14:21:30 +0000
Message-ID: <194758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194758
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the interface name available in up/down hooks in the variable `i`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194758
base-commit: c653577537d9b16ffd04e3e2f3bc702cacc1a343
