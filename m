From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 1.14.0 -> 1.14.2
Date: Fri, 28 Apr 2023 14:47:04 +0000
Message-ID: <228733.rc1180504466@nixpkgs.nixlore.dev>
In-Reply-To: <228733.patch.a29105187b69@nixpkgs.nixlore.dev>
References: <228733@nixpkgs.nixlore.dev> <228733.patch.a29105187b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228733#discussion_r1180504466
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -1,5 +1,6 @@
>  { lib
>  , fetchFromGitHub
> +, fetchpatch

```suggestion
```
