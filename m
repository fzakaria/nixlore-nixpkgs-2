From: "anpryl" <anpryl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package duplicates xdragon and dragon-drop
Date: Sat, 05 Mar 2022 10:37:16 +0000
Message-ID: <162874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162874
X-GitHub-Login: anpryl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There are two same packages with different names: [xdragon](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/misc/xdragon/default.nix#L23) and [dragon-drop](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/tools/X11/dragon-drop/default.nix#L22).

I believe one of them can be removed and another one aliased to first.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162874
