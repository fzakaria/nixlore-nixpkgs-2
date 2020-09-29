From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-install` doesn't support `--impure` flakes
Date: Tue, 29 Sep 2020 20:35:58 +0000
Message-ID: <99114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99114
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would negatively affect users who rely on impurities and want to re-install their flakes-based system.

See https://github.com/NixOS/nixpkgs/pull/99038 for inspiration using `nixos-rebuild`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99114
