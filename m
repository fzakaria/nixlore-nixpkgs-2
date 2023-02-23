From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ExprTk to tag 0.0.2
Date: Thu, 23 Feb 2023 21:43:17 +0000
Message-ID: <217617.rc1116276344@nixpkgs.nixlore.dev>
In-Reply-To: <217617.patch.a3b986124252@nixpkgs.nixlore.dev>
References: <217617@nixpkgs.nixlore.dev> <217617.patch.a3b986124252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217617#discussion_r1116276344
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exprtk/default.nix b/pkgs/development/libraries/exprtk/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "exprtk";
> -  version = "unstable-2021-12-31";
> +  version = "unstable-2023-01-01";

```suggestion
  version = "0.0.2";
```
