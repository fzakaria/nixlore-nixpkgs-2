From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evscript: Init at git-47f86f0
Date: Thu, 07 Jan 2021 11:59:19 +0000
Message-ID: <96039.rc553284961@nixpkgs.nixlore.dev>
In-Reply-To: <96039.patch.8ac4b7c7fd34@nixpkgs.nixlore.dev>
References: <96039@nixpkgs.nixlore.dev> <96039.patch.8ac4b7c7fd34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96039#discussion_r553284961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/evscript/default.nix b/pkgs/tools/inputmethods/evscript/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, rustPlatform, fetchFromGitHub }:
> +
> +with builtins;
> +

```suggestion
```
