From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bitwig-studio3: 3.1.3 -> 3.2.2
Date: Sun, 21 Jun 2020 08:39:16 +0000
Message-ID: <90461.rc443196534@nixpkgs.nixlore.dev>
In-Reply-To: <90461.patch.66bafd1ceefb@nixpkgs.nixlore.dev>
References: <90461@nixpkgs.nixlore.dev> <90461.patch.66bafd1ceefb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90461#discussion_r443196534
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -2,11 +2,11 @@
>  
>  bitwig-studio1.overrideAttrs (oldAttrs: rec {
>    name = "bitwig-studio-${version}";
> -  version = "3.1.3";
> +  version = "3.2.1";

```suggestion
  version = "3.2.2";
```
