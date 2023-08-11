From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: 1.25.0 -> 1.26.0
Date: Fri, 11 Aug 2023 08:42:25 +0000
Message-ID: <248291.rc1291067266@nixpkgs.nixlore.dev>
In-Reply-To: <248291.rc1289688929@nixpkgs.nixlore.dev>
References: <248291@nixpkgs.nixlore.dev> <248291.rc1289688929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248291#discussion_r1291067266
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -3,13 +3,13 @@ let
>    short_hash = "86497a5";

Maybe this could be part of an "passthru.updateScript"?
