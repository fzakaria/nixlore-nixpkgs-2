From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.17.0 -> 0.17.1
Date: Mon, 01 Nov 2021 20:04:21 +0000
Message-ID: <144150.rc740494083@nixpkgs.nixlore.dev>
In-Reply-To: <144150.patch.fb2e909bba9b@nixpkgs.nixlore.dev>
References: <144150@nixpkgs.nixlore.dev> <144150.patch.fb2e909bba9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144150#discussion_r740494083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -8,16 +8,16 @@
> [...]
> +  version = "0.17.1";
>  
>    src = fetchFromGitHub {
>      owner = "pkolaczk";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-JygW1Ri9BA4Qssu6MlQCCjnAok9OD2pcGdavOyHxbIo=";
> +    sha256 = "sha256-k1M+6THT6KtX37svULFCVSv7GciDD1BQsg0w8XuW6hM=";

```suggestion
    sha256 = "04zajrxz2c0dn98503w3r0cznasm8aqm0bxvvxbsps6k67lkwlwk";
```
