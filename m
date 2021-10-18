From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: 6.29 -> 6.38
Date: Mon, 18 Oct 2021 09:48:06 +0000
Message-ID: <141914.rc730753473@nixpkgs.nixlore.dev>
In-Reply-To: <141914.patch.97d32431b188@nixpkgs.nixlore.dev>
References: <141914@nixpkgs.nixlore.dev> <141914.patch.97d32431b188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141914#discussion_r730753473
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -17,12 +17,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "reaper";
> -  version = "6.29";
> +  version = "6.37";

```suggestion
  version = "6.38";
```
