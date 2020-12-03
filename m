From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-dav: 0.20.0 -> 0.30.6
Date: Thu, 03 Dec 2020 09:50:50 +0000
Message-ID: <105519.rc535026224@nixpkgs.nixlore.dev>
In-Reply-To: <105519.r543778483@nixpkgs.nixlore.dev>
References: <105519@nixpkgs.nixlore.dev> <105519.r543778483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105519#discussion_r535026224
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
> @@ -20,13 +20,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "ephemeral";
> -  version = "6.4.1";
> +  version = "7.0.4";

seems like this unrelated commit snuck in?
