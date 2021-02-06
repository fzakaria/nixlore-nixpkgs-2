From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.47 -> 3.49
Date: Sat, 06 Feb 2021 15:53:06 +0000
Message-ID: <112159.rc571450992@nixpkgs.nixlore.dev>
In-Reply-To: <112159.patch.0dfbd51cfca4@nixpkgs.nixlore.dev>
References: <112159@nixpkgs.nixlore.dev> <112159.patch.0dfbd51cfca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112159#discussion_r571450992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
> @@ -4,11 +4,11 @@
>  , bzip2 ? null }:

```suggestion
, bzip2 }:
```
