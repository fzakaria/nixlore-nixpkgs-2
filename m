From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Mon, 29 Nov 2021 01:21:18 +0000
Message-ID: <147786.rc757985129@nixpkgs.nixlore.dev>
In-Reply-To: <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev> <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r757985129
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asusctl/default.nix b/pkgs/tools/misc/asusctl/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, rustPlatform, fetchFromGitLab, pkg-config, udev }:
> +
> +

```suggestion
```
