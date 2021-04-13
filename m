From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-m17n: init at 5.0.4
Date: Tue, 13 Apr 2021 18:44:42 +0000
Message-ID: <119357.rc612693279@nixpkgs.nixlore.dev>
In-Reply-To: <119357.patch.e2df234ad6ae@nixpkgs.nixlore.dev>
References: <119357@nixpkgs.nixlore.dev> <119357.patch.e2df234ad6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119357#discussion_r612693279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-m17n.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-m17n.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
