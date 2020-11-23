From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pgweb, a light and fast web-based PostgreSQL database browser
Date: Mon, 23 Nov 2020 13:47:55 +0000
Message-ID: <104597.rc528714493@nixpkgs.nixlore.dev>
In-Reply-To: <104597.rc528424180@nixpkgs.nixlore.dev>
References: <104597@nixpkgs.nixlore.dev> <104597.rc528424180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104597#discussion_r528714493
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pgweb/default.nix b/pkgs/development/tools/database/pgweb/default.nix
> @@ -0,0 +1,26 @@
> +{ buildGoPackage, fetchFromGitHub, lib }:

So it's good like it is now?
