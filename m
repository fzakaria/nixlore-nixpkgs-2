From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi: added support for aarch64-darwin and added script to help fetch latest plugins version
Date: Thu, 26 Aug 2021 05:26:47 +0000
Message-ID: <134624.rc696300863@nixpkgs.nixlore.dev>
In-Reply-To: <134624.patch.138b67e98fd5@nixpkgs.nixlore.dev>
References: <134624@nixpkgs.nixlore.dev> <134624.patch.138b67e98fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134624#discussion_r696300863
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/data.nix b/pkgs/tools/admin/pulumi/data.nix
> @@ -1,12 +1,12 @@
>  # DO NOT EDIT! This file is generated automatically by update.sh
>  { }:
>  {
> -  version = "3.10.0";
> +  version = "3.10.2";

Mind upgrading to the latest Pulumi and plugins?
