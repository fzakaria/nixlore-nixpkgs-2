From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: 1.5.0 -> 1.5.1
Date: Mon, 09 Oct 2023 22:11:26 +0000
Message-ID: <259938.rc1350846776@nixpkgs.nixlore.dev>
In-Reply-To: <259938.patch.9fa17053ccc5@nixpkgs.nixlore.dev>
References: <259938@nixpkgs.nixlore.dev> <259938.patch.9fa17053ccc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259938#discussion_r1350846776
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/OSCAR/default.nix b/pkgs/applications/misc/OSCAR/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  version = "1.5.1";
>  
>    src = fetchFromGitLab {
>      owner = "pholy";
>      repo = "OSCAR-code";
>      rev = "v${version}";
> -    sha256 = "sha256-eaj2/ioh9dXxWv7X/IZv7m/oVcU6t7r+mK5YrrViF2w=";
> +    sha256 = "sha256-FBHbPtMZeIgcR1pQflfEWK2FS8bquctXaeY/yaZofHg=";

LGTM
