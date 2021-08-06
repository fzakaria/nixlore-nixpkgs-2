From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: add `tags` argument
Date: Fri, 06 Aug 2021 02:15:37 +0000
Message-ID: <132190.rc683898836@nixpkgs.nixlore.dev>
In-Reply-To: <132190.rc682674946@nixpkgs.nixlore.dev>
References: <132190@nixpkgs.nixlore.dev> <132190.rc682674946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132190#discussion_r683898836
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -112,16 +112,6 @@ done
>  
>  Both `buildGoModule` and `buildGoPackage` can be tweaked to behave slightly differently, if the following attributes are used:
>  
> -### `buildFlagsArray` and `buildFlags`: {#ex-goBuildFlags-noarray}

https://github.com/NixOS/nixpkgs/pull/132845
