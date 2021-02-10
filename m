From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.dracula: unstable-2020-12-28 -> unstable-2021-02-09
Date: Wed, 10 Feb 2021 09:30:44 +0000
Message-ID: <112608.rc573573240@nixpkgs.nixlore.dev>
In-Reply-To: <112608.patch.774d921e130f@nixpkgs.nixlore.dev>
References: <112608@nixpkgs.nixlore.dev> <112608.patch.774d921e130f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112608#discussion_r573573240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -129,12 +129,12 @@ in rec {
>  
>    dracula = mkDerivation rec {
>      pluginName = "dracula";
> -    version = "unstable-2020-12-28";
> +    version = "unstable-2021-2-09";

```suggestion
    version = "unstable-2021-02-09";
```
