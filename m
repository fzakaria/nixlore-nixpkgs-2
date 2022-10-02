From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows-nvim: init at 2022-09-18
Date: Sun, 02 Oct 2022 14:59:48 +0000
Message-ID: <191906.rc985251938@nixpkgs.nixlore.dev>
In-Reply-To: <191906.rc985067544@nixpkgs.nixlore.dev>
References: <191906@nixpkgs.nixlore.dev> <191906.rc985067544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191906#discussion_r985251938
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -12706,6 +12706,18 @@ final: prev:
>      meta.homepage = "https://github.com/gcmt/wildfire.vim/";
>    };
>  
> +  windows-nvim = buildVimPluginFrom2Nix {

Done
