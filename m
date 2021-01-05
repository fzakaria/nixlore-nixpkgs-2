From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-git-helper: 1.1.0 -> 1.1.1
Date: Tue, 05 Jan 2021 20:57:17 +0000
Message-ID: <108513.rc552189941@nixpkgs.nixlore.dev>
In-Reply-To: <108513.patch.15bbb7deecf4@nixpkgs.nixlore.dev>
References: <108513@nixpkgs.nixlore.dev> <108513.patch.15bbb7deecf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108513#discussion_r552189941
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix b/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
>      owner  = "languitar";
>      repo   = "pass-git-helper";
>      rev    = "v${version}";
> -    sha256 = "18nvwlp0w4aqj268wly60rnjzqw2d8jl0hbs6bkwp3hpzzz5g6yd";
> +    sha256 = "TODO";

```suggestion
    sha256 = "sha256-GdsFPpBdoEaOCmdKxw5xTuFOcGFH94w5q/lV891lCUs=";
```

Here you go.
