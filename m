From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] innernet: init at 1.0.0
Date: Thu, 15 Apr 2021 05:58:29 +0000
Message-ID: <118007.rc613776816@nixpkgs.nixlore.dev>
In-Reply-To: <118007.rc604302461@nixpkgs.nixlore.dev>
References: <118007@nixpkgs.nixlore.dev> <118007.rc604302461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118007#discussion_r613776816
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/innernet/default.nix b/pkgs/tools/networking/innernet/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, rustPlatform, fetchFromGitHub, llvmPackages, linuxHeaders, sqlite }:

I guess it's not!
