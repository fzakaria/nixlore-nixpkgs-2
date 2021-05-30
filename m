From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 16:41:10 +0000
Message-ID: <123287.rc642100573@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc641078411@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc641078411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642100573
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xarcan/default.nix b/pkgs/servers/x11/xarcan/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +}:
> +
> +let
> +  pname = "xarcan";
> +
> +  version = "master";
> +
> +  gitCommit = "3dc5f8114bef88104e93276c2ccd957c0789df3a";

Fixed
