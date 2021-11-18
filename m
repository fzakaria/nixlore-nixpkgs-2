From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kio-fuse: init at 5.0.1
Date: Thu, 18 Nov 2021 12:06:32 +0000
Message-ID: <138492.rc752178243@nixpkgs.nixlore.dev>
In-Reply-To: <138492.patch.2d28b801c3bb@nixpkgs.nixlore.dev>
References: <138492@nixpkgs.nixlore.dev> <138492.patch.2d28b801c3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138492#discussion_r752178243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/kio-fuse/default.nix b/pkgs/tools/filesystems/kio-fuse/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, mkDerivation
> +, fetchgit
> +, cmake
> +, extra-cmake-modules
> +, kio
> +, fuse3
> +, ...

```suggestion
```
