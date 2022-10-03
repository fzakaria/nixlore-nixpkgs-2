From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesher: init at 0.2.6
Date: Mon, 03 Oct 2022 18:20:39 +0000
Message-ID: <194169.rc986093209@nixpkgs.nixlore.dev>
In-Reply-To: <194169.rc985755597@nixpkgs.nixlore.dev>
References: <194169@nixpkgs.nixlore.dev> <194169.rc985755597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194169#discussion_r986093209
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wesher/default.nix b/pkgs/servers/wesher/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildGoModule, fetchFromGitHub }:

I definitely agree with this, changes in https://github.com/NixOS/nixpkgs/pull/194169/commits/2f737c64af82f1e0983e8a619711fe1c8e28d8cf
