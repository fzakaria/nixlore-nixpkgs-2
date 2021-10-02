From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [21.05] Revert "fragments: init at 1.5"
Date: Sat, 02 Oct 2021 06:59:46 +0000
Message-ID: <140243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140243
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#137369

I'm sorry.  The additional dependencies for `transmission` caused multiple issues, so let's not have those in 21.05 at least.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140243
base-commit: e13415439621ab8cc41b0e76a9dd623c3baeb8ac
