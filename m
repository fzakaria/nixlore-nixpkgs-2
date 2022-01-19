From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.10.0 -> 0.1.0
Date: Wed, 19 Jan 2022 19:52:58 +0000
Message-ID: <155710.rc788088345@nixpkgs.nixlore.dev>
In-Reply-To: <155710.rc788086558@nixpkgs.nixlore.dev>
References: <155710@nixpkgs.nixlore.dev> <155710.rc788086558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155710#discussion_r788088345
X-GitHub-Login: FedX-sudo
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

Wait, that is weird, look at the releases page. https://github.com/Byron/gitoxide/releases/tag/git-index-v0.1.0
