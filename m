From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agebox: 0.6.0 -> 0.6.1
Date: Sat, 16 Oct 2021 07:12:47 +0000
Message-ID: <141741.rc730224639@nixpkgs.nixlore.dev>
In-Reply-To: <141741.rc730211330@nixpkgs.nixlore.dev>
References: <141741@nixpkgs.nixlore.dev> <141741.rc730211330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141741#discussion_r730224639
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/agebox/default.nix b/pkgs/tools/security/agebox/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "slok";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1mg16xxvsbm5jxlkdjyi3nsvzj37858d9ksh1wsa9ycxj2qipgw2";
> +    sha256 = "1gi6lj3dpckhsx6hdpdnr8rclqgfkbdmkzx966nlxyi52bjfzbsv";
>    };
>    vendorSha256 = "1gw83bd14ig18y8si3f94iivx2ir1vw4b5b95fp6r7qhfp0rgbih";

No, no changes have been made between the 0.6.0 and the 0.6.1.

https://github.com/slok/agebox/commits/v0.6.0/go.sum
https://github.com/slok/agebox/commits/v0.6.1/go.sum
