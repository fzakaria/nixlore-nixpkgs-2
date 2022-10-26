From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_haskellPackages.taffybar:_Compilation_with_newer_gh?= =?utf-8?q?cs_is_now_unbroken=E2=80=A6?=
Date: Wed, 26 Oct 2022 18:41:55 +0000
Message-ID: <197957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197957
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… in version 4.0.0

@rvl you are listed as a taffybar maintainer in nix I believe. This issue was fixed in https://github.com/taffybar/taffybar/pull/541 , which is now included in the latest official taffybar release. I'm not up to date on how exactly hackage-packages.nix is generated these days. Will this latest change get picked up?

Also cc @cumber

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197957
base-commit: 45fd6074acd143f12d0b209e6c3db65c956c51b9
