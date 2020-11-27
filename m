From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geomyidae: init at 0.34
Date: Fri, 27 Nov 2020 23:46:55 +0000
Message-ID: <98851.rc531808804@nixpkgs.nixlore.dev>
In-Reply-To: <98851.patch.e76fe3ded6fa@nixpkgs.nixlore.dev>
References: <98851@nixpkgs.nixlore.dev> <98851.patch.e76fe3ded6fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98851#discussion_r531808804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gopher/geomyidae/default.nix b/pkgs/servers/gopher/geomyidae/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchgit, libressl }:
> +
> +stdenv.mkDerivation rec {
> +

```suggestion
```
