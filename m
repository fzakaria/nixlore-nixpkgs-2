From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Tue, 15 Dec 2020 20:49:07 +0000
Message-ID: <106000.rc543675980@nixpkgs.nixlore.dev>
In-Reply-To: <106000.rc543674290@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev> <106000.rc543674290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#discussion_r543675980
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, makeDesktopItem, makeWrapper, lndir, config
> -, replace, fetchurl, zip, unzip, jq, xdg_utils
> +

![image](https://user-images.githubusercontent.com/22085373/102271190-58b93180-3f1f-11eb-9663-08be24929a20.png)
