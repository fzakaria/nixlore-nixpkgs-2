From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add dependencies
Date: Thu, 13 Jul 2023 14:56:44 +0000
Message-ID: <234318.rc1262686358@nixpkgs.nixlore.dev>
In-Reply-To: <234318.rc1262502120@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev> <234318.rc1262502120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318#discussion_r1262686358
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , fetchFromGitHub
>  , python3Packages
> +, tesseract

I didn't see that, fair enough.
