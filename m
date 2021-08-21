From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Sat, 21 Aug 2021 15:43:13 +0000
Message-ID: <134913.rc693369362@nixpkgs.nixlore.dev>
In-Reply-To: <134913.patch.7e59877fe110@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev> <134913.patch.7e59877fe110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#discussion_r693369362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
> @@ -44,7 +62,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://glm.g-truc.net/";

```suggestion
    homepage = "https://github.com/g-truc/glm";
```
