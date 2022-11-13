From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chia: 1.6.0 -> 1.6.1
Date: Sun, 13 Nov 2022 00:32:52 +0000
Message-ID: <200769.rc1020822514@nixpkgs.nixlore.dev>
In-Reply-To: <200769.patch.1910d393703f@nixpkgs.nixlore.dev>
References: <200769@nixpkgs.nixlore.dev> <200769.patch.1910d393703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200769#discussion_r1020822514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -1,26 +1,22 @@
>  { lib
>  , cacert
>  , fetchFromGitHub
> +, fetchpatch

```suggestion
```
is that used?
