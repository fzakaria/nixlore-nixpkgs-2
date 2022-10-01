From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.38.9 -> 0.39.0
Date: Sat, 01 Oct 2022 07:16:35 +0000
Message-ID: <191449.rc985062790@nixpkgs.nixlore.dev>
In-Reply-To: <191449.rc985062266@nixpkgs.nixlore.dev>
References: <191449@nixpkgs.nixlore.dev> <191449.rc985062266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191449#discussion_r985062790
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terragrunt/default.nix b/pkgs/applications/networking/cluster/terragrunt/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "gruntwork-io";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-rfAVgnFAxEguFuY+Gfe/T0NcsD6LmPSquxuTR0bRqXQ=";
> +    sha256 = "sha256-Y8t5rThkPD3FzY25L2lOIvktU5+NwBZtq9Pn3VzQQf4=";
>    };
>  
>    vendorSha256 = "sha256-CqImT90jFFLi6XR7jfzFKwhnCHK6B+aM+Ba/L+G3bEg=";

> vendor has was not updated

https://github.com/gruntwork-io/terragrunt/compare/v0.38.9...v0.39.0

There hasn't been any changes to the modules?
