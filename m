From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init smarttab-kak at 2021-02-24
Date: Tue, 06 Jul 2021 00:37:51 +0000
Message-ID: <129132.rc664167504@nixpkgs.nixlore.dev>
In-Reply-To: <129132.patch.f441c4433edf@nixpkgs.nixlore.dev>
References: <129132@nixpkgs.nixlore.dev> <129132.patch.f441c4433edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129132#discussion_r664167504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
> @@ -15,18 +15,6 @@ let
>      meta.homepage = "https://github.com/greenfork/active-window.kak/";
>    };
>  
> -  auto-pairs-kak = buildKakounePluginFrom2Nix {

https://github.com/NixOS/nixpkgs/blob/75ed0e1263cadb0cb2f12cece7cb07c69bda7272/pkgs/applications/editors/kakoune/plugins/aliases.nix#L40
