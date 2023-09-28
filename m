From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: init at unstable-2023-09-28
Date: Thu, 28 Sep 2023 17:06:24 +0000
Message-ID: <257673.rc1340448904@nixpkgs.nixlore.dev>
In-Reply-To: <257673.rc1340440866@nixpkgs.nixlore.dev>
References: <257673@nixpkgs.nixlore.dev> <257673.rc1340440866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257673#discussion_r1340448904
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  pkgs,
> +  stdenv,

They've been removed now. Thanks, nice catch.
