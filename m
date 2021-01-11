From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psw: init at 0.1.2
Date: Mon, 11 Jan 2021 03:08:26 +0000
Message-ID: <108986.rc554670046@nixpkgs.nixlore.dev>
In-Reply-To: <108986.patch.351b180f2a69@nixpkgs.nixlore.dev>
References: <108986@nixpkgs.nixlore.dev> <108986.patch.351b180f2a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108986#discussion_r554670046
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/psw/default.nix b/pkgs/tools/misc/psw/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv

See https://github.com/NixOS/nixpkgs/issues/108938.

```suggestion
{ lib
```
