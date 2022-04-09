From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: 3.5.0 -> 3.5.1
Date: Sat, 09 Apr 2022 01:03:21 +0000
Message-ID: <167945.rc846554667@nixpkgs.nixlore.dev>
In-Reply-To: <167945.rc846551533@nixpkgs.nixlore.dev>
References: <167945@nixpkgs.nixlore.dev> <167945.rc846551533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167945#discussion_r846554667
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -22,14 +22,6 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Ngfs15YKLfSBOKju3BzpZFnenB370jId2G1g9Qy1y5w=";
>    };
>  
> -  patches = [

yup, thanks for the review :)
