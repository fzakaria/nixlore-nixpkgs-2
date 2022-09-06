From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sscep: init at 0.10.0
Date: Tue, 06 Sep 2022 13:39:48 +0000
Message-ID: <141630.rc963722557@nixpkgs.nixlore.dev>
In-Reply-To: <141630.patch.7306c75b5112@nixpkgs.nixlore.dev>
References: <141630@nixpkgs.nixlore.dev> <141630.patch.7306c75b5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141630#discussion_r963722557
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sscep/default.nix b/pkgs/tools/security/sscep/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
