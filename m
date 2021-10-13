From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-format: init at 0.50400.0
Date: Wed, 13 Oct 2021 03:14:37 +0000
Message-ID: <141422.rc727665911@nixpkgs.nixlore.dev>
In-Reply-To: <141422@nixpkgs.nixlore.dev>
References: <141422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141422#discussion_r727665911
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -86,7 +86,7 @@ let
>      };
>      syntax = fetchSwiftRelease {
>        repo = "swift-syntax";
> -      sha256 = "1y9agx9bg037xjhkwc28xm28kjyqydgv21s4ijgy5l51yg1g0daj";
> +      sha256 = "1y9agx9bg037xjhkwc28xm28kjyqydgv21s4ijgy5l51yg1g0dajc";

bad sha256, did you intend to modify this?
