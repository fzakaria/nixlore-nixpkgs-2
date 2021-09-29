From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.deoplete-emoji: Drop plugin
Date: Wed, 29 Sep 2021 22:40:44 +0000
Message-ID: <139620.rc718932977@nixpkgs.nixlore.dev>
In-Reply-To: <139620.patch.39f0cfdd1211@nixpkgs.nixlore.dev>
References: <139620@nixpkgs.nixlore.dev> <139620.patch.39f0cfdd1211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139620#discussion_r718932977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -1289,18 +1289,6 @@ final: prev:
>      meta.homepage = "https://github.com/deoplete-plugins/deoplete-dictionary/";
>    };
>  
> -  deoplete-emoji = buildVimPluginFrom2Nix {

Missed to add an alias.
