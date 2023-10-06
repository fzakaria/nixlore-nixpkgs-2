From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Fri, 06 Oct 2023 18:15:50 +0000
Message-ID: <240329.rc1349171638@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1349142296@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1349142296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1349171638
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42283,4 +42283,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +

Oh yeah, I have this locally, forgot to add it to the PR.
