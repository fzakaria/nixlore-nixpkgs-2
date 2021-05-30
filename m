From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbuffer: Clarify gpl3 license
Date: Sun, 30 May 2021 02:24:31 +0000
Message-ID: <124664.rc642007656@nixpkgs.nixlore.dev>
In-Reply-To: <124664.patch.673b72e8696e@nixpkgs.nixlore.dev>
References: <124664@nixpkgs.nixlore.dev> <124664.patch.673b72e8696e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124664#discussion_r642007656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mbuffer/default.nix b/pkgs/tools/misc/mbuffer/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      homepage = "http://www.maier-komor.de/mbuffer.html";

```suggestion
    homepage = "https://www.maier-komor.de/mbuffer.html";
```
