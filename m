From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeowners: Add myself to autoPatchelfHook
Date: Sat, 09 Jan 2021 17:03:56 +0000
Message-ID: <108839.rc554448617@nixpkgs.nixlore.dev>
In-Reply-To: <108839.rc554444625@nixpkgs.nixlore.dev>
References: <108839@nixpkgs.nixlore.dev> <108839.rc554444625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108839#discussion_r554448617
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -26,17 +26,18 @@
> [...]
> -/pkgs/top-level/splice.nix            @Ericson2314 @matthewbauer
> -/pkgs/top-level/release-cross.nix     @Ericson2314 @matthewbauer
> -/pkgs/stdenv/generic                  @Ericson2314 @matthewbauer
> -/pkgs/stdenv/cross                    @Ericson2314 @matthewbauer
> -/pkgs/build-support/cc-wrapper        @Ericson2314 @orivej
> -/pkgs/build-support/bintools-wrapper  @Ericson2314 @orivej
> -/pkgs/build-support/setup-hooks       @Ericson2314
> +/default.nix                                     @nbp

As mentioned in the commit message, I changed this to make it consistent with all the other entries. only adding that one line makes it pretty much stand out.
