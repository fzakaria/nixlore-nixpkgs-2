From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: 0.3.2 -> 0.3.3
Date: Thu, 12 May 2022 20:14:42 +0000
Message-ID: <172712.rc871772614@nixpkgs.nixlore.dev>
In-Reply-To: <172712.rc871754929@nixpkgs.nixlore.dev>
References: <172712@nixpkgs.nixlore.dev> <172712.rc871754929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172712#discussion_r871772614
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
> @@ -36,8 +36,8 @@ let
>      src = fetchFromGitHub {
>        owner = "clojupyter";
>        repo = "clojupyter";
> -      rev = "0.3.2";
> -      sha256 = "1wphc7h74qlm9bcv5f95qhq1rq9gmcm5hvjblb01vffx996vr6jz";
> +      rev = "0.3.3";

Also a good catch -- sorry for missing. Updated with latest force push.
