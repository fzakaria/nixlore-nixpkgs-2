From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teos: 0.1.2 -> 0.2.0
Date: Wed, 08 Feb 2023 22:24:19 +0000
Message-ID: <215182.rc1100744679@nixpkgs.nixlore.dev>
In-Reply-To: <215182.rc1100730550@nixpkgs.nixlore.dev>
References: <215182@nixpkgs.nixlore.dev> <215182.rc1100730550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215182#discussion_r1100744679
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/teos/default.nix b/pkgs/applications/blockchains/teos/default.nix
> @@ -60,10 +60,10 @@ in
>  
>    teos-watchtower-plugin = rustPlatform.buildRustPackage {
>      pname = "teos-watchtower-plugin";
> -    cargoSha256 = "sha256-xL+DiEfgBYJQ1UJm7LAr1/f34pkU8FRl4Seic8MFAlM=";
> +    cargoSha256 = "sha256-3ke1qTFw/4I5dPLuPjIGp1n2C/eRfPB7A6ErMFfwUzE=)";

Sorry for that, I have pushed the changes too early. The teos compilation is still running on my machine :)
