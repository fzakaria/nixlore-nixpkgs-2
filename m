From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpwgraph: init at 0.0.9
Date: Fri, 26 Nov 2021 11:40:19 +0000
Message-ID: <147379.rc757434745@nixpkgs.nixlore.dev>
In-Reply-To: <147379.patch.a0155bedf318@nixpkgs.nixlore.dev>
References: <147379@nixpkgs.nixlore.dev> <147379.patch.a0155bedf318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147379#discussion_r757434745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qpwgraph/default.nix b/pkgs/applications/audio/qpwgraph/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, mkDerivation, fetchFromGitLab
> +, cmake, pkg-config
> +, alsa-lib, pipewire
> +, ...

```suggestion
```
