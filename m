From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: 0.7.2 -> 0.8.0
Date: Thu, 21 Jan 2021 08:16:13 +0000
Message-ID: <110269.rc561676818@nixpkgs.nixlore.dev>
In-Reply-To: <110269.patch.53465a02c0f6@nixpkgs.nixlore.dev>
References: <110269@nixpkgs.nixlore.dev> <110269.patch.53465a02c0f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110269#discussion_r561676818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
> @@ -14,13 +14,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mtxclient";
> -  version = "0.3.1";

Please put this update into a separate commit.
