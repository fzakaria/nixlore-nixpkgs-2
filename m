From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .gitignore: add result ignore, accept python module
Date: Fri, 16 Sep 2022 09:07:03 +0000
Message-ID: <191462.rc972808330@nixpkgs.nixlore.dev>
In-Reply-To: <191462.patch.006ed159b5cf@nixpkgs.nixlore.dev>
References: <191462@nixpkgs.nixlore.dev> <191462.patch.006ed159b5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191462#discussion_r972808330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -6,6 +6,7 @@
>  .vscode/
>  outputs/
>  result-*
> +result

```suggestion
result*
```
