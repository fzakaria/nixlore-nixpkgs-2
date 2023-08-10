From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] termusic: 0.7.10 -> 0.7.11
Date: Thu, 10 Aug 2023 16:37:39 +0000
Message-ID: <247425.rc1290403822@nixpkgs.nixlore.dev>
In-Reply-To: <247425.rc1290400343@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev> <247425.rc1290400343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425#discussion_r1290403822
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
> @@ -12,6 +12,7 @@
>  , rustPlatform
>  , sqlite
>  , stdenv
> +, SystemConfiguration

:thinking: but x86_64 "failed" neutral, no?
