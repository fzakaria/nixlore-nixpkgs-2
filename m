From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Thu, 28 Jan 2021 23:49:27 +0000
Message-ID: <110832.rc566485425@nixpkgs.nixlore.dev>
In-Reply-To: <110832.patch.77a6477b9d74@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev> <110832.patch.77a6477b9d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r566485425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/default.nix b/pkgs/development/python-modules/hg-git/default.nix
> @@ -3,34 +3,28 @@
>  , fetchPypi
>  , dulwich
>  , isPy3k
> +, stdenv

```suggestion
```
