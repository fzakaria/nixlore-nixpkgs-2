From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: Add libstdc++ to the wrapper
Date: Sat, 06 May 2023 10:03:06 +0000
Message-ID: <230234.rc1186674299@nixpkgs.nixlore.dev>
In-Reply-To: <230234.patch.19bb652ec2dc@nixpkgs.nixlore.dev>
References: <230234@nixpkgs.nixlore.dev> <230234.patch.19bb652ec2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230234#discussion_r1186674299
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -5,6 +5,7 @@
>  , makeWrapper
>  , electron
>  , git
> +, gcc

```suggestion
```
