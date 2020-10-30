From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.4.3 -> 0.5.0
Date: Fri, 30 Oct 2020 21:46:12 +0000
Message-ID: <102180.rc515396933@nixpkgs.nixlore.dev>
In-Reply-To: <102180.patch.f5ac1c66f05f@nixpkgs.nixlore.dev>
References: <102180@nixpkgs.nixlore.dev> <102180.patch.f5ac1c66f05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102180#discussion_r515396933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -3,9 +3,17 @@
>  , rustPlatform
>  , withFzf ? true
>  , fzf
> +

this new can be removed :)
