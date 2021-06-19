From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Sat, 19 Jun 2021 14:10:46 +0000
Message-ID: <108063.rc654800868@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r654800868
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/toc.md b/doc/toc.md
> @@ -0,0 +1,99 @@
> [...]
> +  * [](#sec-fhs-environments)
> +  * [](#sec-pkgs-mkShell)
> +* [](#chap-images)
> +  * [](#sec-pkgs-appimageTools)
> +  * [](#sec-pkgs-dockerTools)
> +  * [](#sec-pkgs-ociTools)
> +  * [](#sec-pkgs-snapTools)
> +*[](#chap-language-support)

```suggestion
* [](#chap-language-support)
```

that should fix it i guess
