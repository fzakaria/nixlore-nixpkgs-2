From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.10.0 -> 0.1.0
Date: Wed, 19 Jan 2022 19:50:23 +0000
Message-ID: <155710.rc788086558@nixpkgs.nixlore.dev>
In-Reply-To: <155710.patch.2dc28cff0bb6@nixpkgs.nixlore.dev>
References: <155710@nixpkgs.nixlore.dev> <155710.patch.2dc28cff0bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155710#discussion_r788086558
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -12,16 +12,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "gitoxide";
> -  version = "0.10.0";
> +  version = "0.1.0";

tag `v0.1.0` is from 2020-06-12

https://github.com/Byron/gitoxide/tree/v0.1.0

commit [`4624725f54a34dd6b35d3632fb3516965922f60a`](https://github.com/Byron/gitoxide/commit/4624725f54a34dd6b35d3632fb3516965922f60a) AKA tags: `git-index-v0.1.0`/`git-hash-v0.9.0`/`git-features-v0.19.0`/`git-bitmap-v0.0.1` is the latest tagged release
