From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.0.1 -> 4.8.3
Date: Fri, 04 Nov 2022 00:14:34 +0000
Message-ID: <198791.rc1013502544@nixpkgs.nixlore.dev>
In-Reply-To: <198791.patch.35b6a7722d34@nixpkgs.nixlore.dev>
References: <198791@nixpkgs.nixlore.dev> <198791.patch.35b6a7722d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198791#discussion_r1013502544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -21,28 +21,29 @@ let
>  
>  in stdenv.mkDerivation rec {
>    pname = "code-server";
> -  version = "4.0.1";
> -  commit = "7fe23daf009e5234eaa54a1ea5ff26df384c47ac";
> +  version = "4.8.1";
> +  commit = "ca182b9fb51e2b1683d6e154ba5086fc7e8c3238";

```suggestion
```
Purely informational
