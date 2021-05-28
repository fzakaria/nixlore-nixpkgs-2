From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Fri, 28 May 2021 00:48:56 +0000
Message-ID: <123287.rc641078411@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r641078411
X-GitHub-Login: AndersonTorres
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

```suggestion
```

There is no necessity of this here.
