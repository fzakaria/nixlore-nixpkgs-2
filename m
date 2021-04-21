From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Wed, 21 Apr 2021 00:54:56 +0000
Message-ID: <120010.rc617129006@nixpkgs.nixlore.dev>
In-Reply-To: <120010.patch.1144d39a5bdf@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.patch.1144d39a5bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r617129006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
> @@ -21,6 +21,6 @@ rustPlatform.buildRustPackage rec {
>        "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
>      homepage = "https://www.sozu.io";
>      license = licenses.agpl3;

agpl3Plus or agpl3Only?
