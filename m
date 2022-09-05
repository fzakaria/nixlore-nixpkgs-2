From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replibyte: init at 0.9.7
Date: Mon, 05 Sep 2022 14:18:11 +0000
Message-ID: <189473.rc962953998@nixpkgs.nixlore.dev>
In-Reply-To: <189473.patch.de1dbd7a0219@nixpkgs.nixlore.dev>
References: <189473@nixpkgs.nixlore.dev> <189473.patch.de1dbd7a0219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189473#discussion_r962953998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/replibyte/default.nix b/pkgs/development/tools/database/replibyte/default.nix
> @@ -0,0 +1,45 @@
> +{ lib

```suggestion
{ lib
, stdenv
```
