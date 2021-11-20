From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.haskell.haskell: 1.6.1 -> 1.7.1
Date: Sat, 20 Nov 2021 19:09:46 +0000
Message-ID: <146528.rc753704626@nixpkgs.nixlore.dev>
In-Reply-To: <146528.patch.50f8516602f4@nixpkgs.nixlore.dev>
References: <146528@nixpkgs.nixlore.dev> <146528.patch.50f8516602f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146528#discussion_r753704626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -866,8 +866,8 @@ let
>          mktplcRef = {
>            name = "haskell";
>            publisher = "haskell";
> -          version = "1.6.1";
> -          sha256 = "1l6nrbqkq1p62dkmzs4sy0rxbid3qa1104s3fd9fzkmc1sldzgsn";
> +          version = "1.7.1";
> +          sha256 = "UWdj2J5z5cTUsfvlU++LRil0tEiAH2AFb1AwBsfMvoY=";

```suggestion
          sha256 = "sha256-UWdj2J5z5cTUsfvlU++LRil0tEiAH2AFb1AwBsfMvoY=";
```
