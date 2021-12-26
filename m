From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shtns: init at 3.5.1
Date: Sun, 26 Dec 2021 21:04:24 +0000
Message-ID: <151061.rc775284800@nixpkgs.nixlore.dev>
In-Reply-To: <151061.patch.ca888b3ac093@nixpkgs.nixlore.dev>
References: <151061@nixpkgs.nixlore.dev> <151061.patch.ca888b3ac093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151061#discussion_r775284800
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/shtns/default.nix b/pkgs/applications/science/physics/shtns/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, fetchgit, fftw } :

```suggestion
{ lib, stdenv, fetchgit, fftw }:
```
