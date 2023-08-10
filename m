From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: 1.25.0 -> 1.26.0
Date: Thu, 10 Aug 2023 07:42:21 +0000
Message-ID: <248291.rc1289703020@nixpkgs.nixlore.dev>
In-Reply-To: <248291.rc1289688929@nixpkgs.nixlore.dev>
References: <248291@nixpkgs.nixlore.dev> <248291.rc1289688929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248291#discussion_r1289703020
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -3,13 +3,13 @@ let
>    short_hash = "86497a5";

That seems like too much hassle to update manually. I actually would just use the version here or set this to dummy hash.
