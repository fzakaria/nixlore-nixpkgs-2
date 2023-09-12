From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: 1.0.1 -> 2.0.0
Date: Tue, 12 Sep 2023 02:22:08 +0000
Message-ID: <254636.rc1322284535@nixpkgs.nixlore.dev>
In-Reply-To: <254636.patch.2908fd4acfc4@nixpkgs.nixlore.dev>
References: <254636@nixpkgs.nixlore.dev> <254636.patch.2908fd4acfc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254636#discussion_r1322284535
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dooit/default.nix b/pkgs/tools/misc/dooit/default.nix
> @@ -5,14 +5,14 @@
> [...]
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "kraanzu";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-7a6xoqbAmnGVUVppQTSo4hH44XFCqBnF7xO7sOVySY0=";
> +    hash = "sha256-4D8X+VtESII1c2b7r6BeCbeULW25uki3y4TcNER/zZU=";

Wrong hash. `sha256-Ipj3ltuewbMIUYRffxxPcJgIPxP5dJAkHpo14ZZKq+k=`
