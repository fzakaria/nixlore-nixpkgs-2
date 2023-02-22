From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] engage: init at 0.1.2
Date: Wed, 22 Feb 2023 01:08:41 +0000
Message-ID: <217439.rc1113723515@nixpkgs.nixlore.dev>
In-Reply-To: <217439.r1308377893@nixpkgs.nixlore.dev>
References: <217439@nixpkgs.nixlore.dev> <217439.r1308377893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217439#discussion_r1113723515
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/engage/default.nix b/pkgs/development/tools/engage/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchgit
> +}:
> +
> +let
> +  pname = "engage";
> +  version = "0.1.2";
> +in
> +

```suggestion
```
