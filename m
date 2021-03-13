From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgx: init at unstable-2021-03-13
Date: Sat, 13 Mar 2021 22:50:52 +0000
Message-ID: <116244.rc593811390@nixpkgs.nixlore.dev>
In-Reply-To: <116244.patch.b67d19710c66@nixpkgs.nixlore.dev>
References: <116244@nixpkgs.nixlore.dev> <116244.patch.b67d19710c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116244#discussion_r593811390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kgx/default.nix b/pkgs/applications/terminal-emulators/kgx/default.nix
> @@ -0,0 +1,77 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
