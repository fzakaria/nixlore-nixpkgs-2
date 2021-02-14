From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.335 -> 0.344
Date: Sun, 14 Feb 2021 18:27:37 +0000
Message-ID: <113125.rc575845978@nixpkgs.nixlore.dev>
In-Reply-To: <113125.rc575840343@nixpkgs.nixlore.dev>
References: <113125@nixpkgs.nixlore.dev> <113125.rc575840343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113125#discussion_r575845978
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hwdata/default.nix b/pkgs/os-specific/linux/hwdata/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    outputHashMode = "recursive";
>    outputHashAlgo = "sha256";

Good question. I don't have the slightest idea. It's a pity the referenced pull request #44606 is no longer available.
