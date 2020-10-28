From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: 10.12 -> 10.13
Date: Wed, 28 Oct 2020 16:23:34 +0000
Message-ID: <101940.rc513583028@nixpkgs.nixlore.dev>
In-Reply-To: <101940.rc513579435@nixpkgs.nixlore.dev>
References: <101940@nixpkgs.nixlore.dev> <101940.rc513579435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101940#discussion_r513583028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -11,14 +11,14 @@ let
>      pname = "MacOS_SDK";
>      inherit version;
>  
> -    # This URL comes from https://swscan.apple.com/content/catalogs/others/index-10.12.merged-1.sucatalog, which we found by:
> -    #  1. Google: site:swscan.apple.com and look for a name that seems appropriate for your version
> +    # This URL comes from https://swscan.apple.com/content/catalogs/others/index-10.13-1.sucatalog.gz, which we found by:
> +    #  1. DuckDuckGo: site:swscan.apple.com and DevSDK .pkg

Google gave me 1 result for the domain and DuckDuckGo has plenty to work with.
