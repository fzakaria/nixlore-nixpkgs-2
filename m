From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.libpcap: init at 1.11.0b7
Date: Sat, 09 Sep 2023 18:34:58 +0000
Message-ID: <249532.rc1320625905@nixpkgs.nixlore.dev>
In-Reply-To: <249532.patch.f453cea72410@nixpkgs.nixlore.dev>
References: <249532@nixpkgs.nixlore.dev> <249532.patch.f453cea72410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249532#discussion_r1320625905
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libpcap/default.nix b/pkgs/development/python-modules/libpcap/default.nix
> @@ -0,0 +1,65 @@
> +{ lib

```suggestion
{ lib
, stdenv
```
