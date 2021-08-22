From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-planner: 2.6.9 -> 2.7
Date: Sun, 22 Aug 2021 15:39:38 +0000
Message-ID: <135307.rc693519852@nixpkgs.nixlore.dev>
In-Reply-To: <135307.patch.6a9976a9c309@nixpkgs.nixlore.dev>
References: <135307@nixpkgs.nixlore.dev> <135307.patch.6a9976a9c309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135307#discussion_r693519852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
> @@ -58,6 +60,8 @@ stdenv.mkDerivation rec {
>      sqlite
>      webkitgtk
>      libgdata # required by some dependency transitively

You don't know which exactly?
