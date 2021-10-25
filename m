From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carp: 0.5.0 -> 0.5.3
Date: Mon, 25 Oct 2021 17:35:46 +0000
Message-ID: <142712.rc735819549@nixpkgs.nixlore.dev>
In-Reply-To: <142712.rc735158445@nixpkgs.nixlore.dev>
References: <142712@nixpkgs.nixlore.dev> <142712.rc735158445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142712#discussion_r735819549
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
> @@ -3,13 +3,13 @@
>  haskellPackages.mkDerivation rec {
>  
>    pname = "carp";

@SuperSandro2000 may I ask what formatter you use? I always format at before submitting using nixfmt and your review comments have always pointed out nothing but whitespace differences which IMO aren't beyond personal preferences.

In case what you are using is standard for Nixpkgs, I'd like to use it before submitting I'm order to avoid these comments.
