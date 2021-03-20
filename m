From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sat, 20 Mar 2021 17:31:43 +0000
Message-ID: <113122.rc598138043@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r598138043
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
> @@ -18,14 +18,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "encode";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-pRdhPAxKZOVbRhOm4881Dn+IRtpX5T3oFuYdtWp3cgY=";
> +    sha256 = "sha256-P4Uki+vlAgVECBUz9UGvv1ip49jmf0kYbyU2/mkWE3U=";
>    };

is this commit included by mistake?
