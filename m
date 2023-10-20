From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smile: init at 2.8.1
Date: Fri, 20 Oct 2023 21:10:41 +0000
Message-ID: <235355.rc1367487044@nixpkgs.nixlore.dev>
In-Reply-To: <235355.patch.57452d93049a@nixpkgs.nixlore.dev>
References: <235355@nixpkgs.nixlore.dev> <235355.patch.57452d93049a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235355#discussion_r1367487044
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smile/package.nix b/pkgs/by-name/sm/smile/package.nix
> @@ -0,0 +1,77 @@
> +{ stdenv
> +, lib

```suggestion
{ lib
```
