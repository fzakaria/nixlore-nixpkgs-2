From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datetime: init at 5.1
Date: Mon, 24 Apr 2023 13:33:45 +0000
Message-ID: <215393.rc1175292260@nixpkgs.nixlore.dev>
In-Reply-To: <215393.rc1172969833@nixpkgs.nixlore.dev>
References: <215393@nixpkgs.nixlore.dev> <215393.rc1172969833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215393#discussion_r1175292260
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -362,6 +362,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - A new `virtualisation.rosetta` module was added to allow running `x86_64` binaries through [Rosetta](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment) inside virtualised NixOS guests on Apple silicon. This feature works by default with the [UTM](https://docs.getutm.app/) virtualisation [package](https://search.nixos.org/packages?channel=unstable&show=utm&from=0&size=1&sort=relevance&type=packages&query=utm).
>  
> +- New module `python3Packages.datetime`

OK great I've removed from the changelog and force pushed an update. Let me know how it looks.
