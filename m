From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: 3.5.0 -> 3.5.1
Date: Sat, 09 Apr 2022 07:14:35 +0000
Message-ID: <167945.rc846587007@nixpkgs.nixlore.dev>
In-Reply-To: <167945.patch.c12c72a135e6@nixpkgs.nixlore.dev>
References: <167945@nixpkgs.nixlore.dev> <167945.patch.c12c72a135e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167945#discussion_r846587007
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -22,14 +21,6 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Ngfs15YKLfSBOKju3BzpZFnenB370jId2G1g9Qy1y5w=";

This also needs to be updated.
https://github.com/NixOS/nixpkgs/pull/167946/commits/08e700c531fd31b3a96e61a31e7b0c3af5ff3ad2 - Can you add this commit?
