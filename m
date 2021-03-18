From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk: add 16.0.0
Date: Thu, 18 Mar 2021 22:27:58 +0000
Message-ID: <116781.rc597284378@nixpkgs.nixlore.dev>
In-Reply-To: <116781.patch.05a48020fd7b@nixpkgs.nixlore.dev>
References: <116781@nixpkgs.nixlore.dev> <116781.patch.05a48020fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116781#discussion_r597284378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/sources.json b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
> @@ -146,27 +146,27 @@
>        "jdk": {
>          "hotspot": {
>            "aarch64": {
> -            "build": "8",
> +            "build": "8.1",

How can the build increase but the download stays the same?
