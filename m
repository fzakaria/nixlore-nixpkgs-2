From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: 1.0.91 -> 1.0.93
Date: Tue, 27 Jun 2023 16:55:54 +0000
Message-ID: <240027.rc1244065063@nixpkgs.nixlore.dev>
In-Reply-To: <240027.patch.66356e1f7ef5@nixpkgs.nixlore.dev>
References: <240027@nixpkgs.nixlore.dev> <240027.patch.66356e1f7ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240027#discussion_r1244065063
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy/default.nix b/pkgs/tools/cd-dvd/ventoy/default.nix
> @@ -183,7 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  meta = {

Was this bugging?
