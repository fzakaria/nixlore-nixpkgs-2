From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atsi: init at 0.0.11
Date: Wed, 12 Apr 2023 09:12:53 +0000
Message-ID: <185105.rc1163851331@nixpkgs.nixlore.dev>
In-Reply-To: <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
References: <185105@nixpkgs.nixlore.dev> <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185105#discussion_r1163851331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atsi/default.nix b/pkgs/tools/misc/atsi/default.nix
> @@ -0,0 +1,30 @@
> +{ lib

```suggestion
{ lib
, stdenv
```
