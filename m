From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Small_fix:_removed_redundant_"lib."_namespace_prefi?= =?utf-8?q?x_because_"with_lib;"_is_already_=E2=80=A6?=
Date: Thu, 14 Apr 2022 11:02:15 +0000
Message-ID: <168616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168616
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small fix. Removed "lib." prefix from mkDefault because "with lib;" is already specified above.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168616
base-commit: 12e23b737b3d4120fd51a35747768443d473bfc2
