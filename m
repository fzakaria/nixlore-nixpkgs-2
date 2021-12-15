From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Wed, 15 Dec 2021 16:50:27 +0000
Message-ID: <150548.rc769808741@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc769781718@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc769781718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r769808741
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -0,0 +1,66 @@
> +{
> +  lib, stdenv, fetchFromGitLab,

Seems to be all over the place, but it makes sense. Added some newlines.
