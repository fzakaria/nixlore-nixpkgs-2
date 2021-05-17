From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synergy: 1.11.1 -> 1.13.1.41
Date: Mon, 17 May 2021 16:27:56 +0000
Message-ID: <123359.rc633681216@nixpkgs.nixlore.dev>
In-Reply-To: <123359.patch.31c9475c6be2@nixpkgs.nixlore.dev>
References: <123359@nixpkgs.nixlore.dev> <123359.patch.31c9475c6be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123359#discussion_r633681216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -82,7 +62,7 @@ stdenv.mkDerivation rec {
>      description = "Share one mouse and keyboard between multiple computers";
>      homepage = "http://synergy-project.org/";

```suggestion
    homepage = "https://symless.com/synergy";
```
