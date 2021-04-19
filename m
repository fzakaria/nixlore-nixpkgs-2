From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 1.1 -> 1.2
Date: Mon, 19 Apr 2021 21:06:01 +0000
Message-ID: <119851.rc616177353@nixpkgs.nixlore.dev>
In-Reply-To: <119851.rc616123384@nixpkgs.nixlore.dev>
References: <119851@nixpkgs.nixlore.dev> <119851.rc616123384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119851#discussion_r616177353
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -19,11 +19,11 @@ let
> [...]
>    pname = "poke";
> -  version = "1.1";
> +  version = "1.2";
>  
>    src = fetchurl {
>      url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
> -    hash = "sha256-zWjfY8dBtBYLEsvqAvJ8RxWCeUZuNEOTDSU1pFLAatY=";
> +    hash = "sha256:0qnz7lc681nxa16rw9n9q4spy9fas6m2adrpb49imh34bgdgh77n";

Done!
