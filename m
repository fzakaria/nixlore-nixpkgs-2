From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: support for mac
Date: Fri, 07 Apr 2023 11:19:15 +0000
Message-ID: <225008.rc1160636196@nixpkgs.nixlore.dev>
In-Reply-To: <225008.patch.62618152d229@nixpkgs.nixlore.dev>
References: <225008@nixpkgs.nixlore.dev> <225008.patch.62618152d229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225008#discussion_r1160636196
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/osrm-backend/default.nix b/pkgs/servers/osrm-backend/default.nix
> @@ -1,4 +1,4 @@
> -{lib, stdenv, fetchFromGitHub, cmake, pkg-config, bzip2, libxml2, libzip, boost, lua, luabind, tbb, expat}:
> +{lib, stdenv, fetchFromGitHub, cmake, pkg-config, bzip2, libxml2, libzip, boost, lua, luabind,  tbb, expat}:

Unnecessary space here.
