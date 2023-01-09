From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: 0.5.10 -> 0.5.12
Date: Mon, 09 Jan 2023 14:36:47 +0000
Message-ID: <209873.rc1064708845@nixpkgs.nixlore.dev>
In-Reply-To: <209873.patch.18a63fa6892a@nixpkgs.nixlore.dev>
References: <209873@nixpkgs.nixlore.dev> <209873.patch.18a63fa6892a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209873#discussion_r1064708845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -23,20 +23,20 @@
> [...]
> -  version = "0.5.10";
> +  version = "0.5.12";
>  
>    src = fetchFromGitHub {
>      owner = "flxzt";
>      repo = "rnote";
>      rev = "v${version}";
>      fetchSubmodules = true;

```suggestion
```
repo has no submodules
