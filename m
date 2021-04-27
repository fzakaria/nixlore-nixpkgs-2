From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xineLib: 1.2.9 -> 1.2.11
Date: Tue, 27 Apr 2021 13:17:05 +0000
Message-ID: <120641.rc621198302@nixpkgs.nixlore.dev>
In-Reply-To: <120641.patch.220c54fc29a8@nixpkgs.nixlore.dev>
References: <120641@nixpkgs.nixlore.dev> <120641.patch.220c54fc29a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120641#discussion_r621198302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xine-lib/default.nix b/pkgs/development/libraries/xine-lib/default.nix
> @@ -38,6 +30,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.xine-project.org/";

```suggestion
    homepage = "https://sourceforge.net/projects/xine/";
```
