From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Wed, 13 Jan 2021 15:58:39 +0000
Message-ID: <105815.rc556636986@nixpkgs.nixlore.dev>
In-Reply-To: <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r556636986
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -156,7 +223,7 @@ let
>            description = "High-Performance Polyglot VM";
>            license = with licenses; [ upl gpl2Classpath bsd3 ];
>            maintainers = with maintainers; [ bandresen volth hlolli glittershark ];

@stevana Maybe adding yourself in maintainers :thinking: ?
