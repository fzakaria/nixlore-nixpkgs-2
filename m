From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeular: 3.9.1 -> 4.7.1
Date: Thu, 05 May 2022 17:26:59 +0000
Message-ID: <168107.rc866150307@nixpkgs.nixlore.dev>
In-Reply-To: <168107.patch.2f99b71368ce@nixpkgs.nixlore.dev>
References: <168107@nixpkgs.nixlore.dev> <168107.patch.2f99b71368ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168107#discussion_r866150307
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timeular/default.nix b/pkgs/applications/office/timeular/default.nix
> @@ -7,13 +7,13 @@
>  }:
>  
>  let
> -  version = "3.9.1";
> +  version = "4.7.1";
>    pname = "timeular";
>    name = "${pname}-${version}";

this is unnecessary
