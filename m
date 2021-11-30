From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pulsar-client-cpp
Date: Tue, 30 Nov 2021 19:17:18 +0000
Message-ID: <146913.rc759587212@nixpkgs.nixlore.dev>
In-Reply-To: <146913.patch.3b8359a198d6@nixpkgs.nixlore.dev>
References: <146913@nixpkgs.nixlore.dev> <146913.patch.3b8359a198d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146913#discussion_r759587212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pulsar-client-cpp/default.nix b/pkgs/development/libraries/pulsar-client-cpp/default.nix
> @@ -0,0 +1,80 @@
> +{ stdenv
> +, lib
> +, pkgs
> +, fetchurl
> +, version ? "2.8.1"
> +, sha512 ? "23i95k6gs5lh6gw6v6hybv6z8rfzc3mfgj2agb6iicad9ia2sf46wr3rqzi9bdhp0c990vcvn72bkz13i0hnh1hj5gnwqin339a2g0x"

Please inline this.
