From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zktree:: init at 0.0.1
Date: Wed, 25 Nov 2020 22:08:11 +0000
Message-ID: <101468.rc530667074@nixpkgs.nixlore.dev>
In-Reply-To: <101468.patch.147fae2bd6cb@nixpkgs.nixlore.dev>
References: <101468@nixpkgs.nixlore.dev> <101468.patch.147fae2bd6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101468#discussion_r530667074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zktree/default.nix b/pkgs/applications/misc/zktree/default.nix
> @@ -0,0 +1,26 @@
> +{ callPackage
> +, lib

```suggestion
{ lib
```
