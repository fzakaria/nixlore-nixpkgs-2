From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.9.3 -> 2.10
Date: Thu, 16 Feb 2023 08:19:33 +0000
Message-ID: <216533.rc1108145297@nixpkgs.nixlore.dev>
In-Reply-To: <216533.rc1107806474@nixpkgs.nixlore.dev>
References: <216533@nixpkgs.nixlore.dev> <216533.rc1107806474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216533#discussion_r1108145297
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cppcheck/default.nix b/pkgs/development/tools/analysis/cppcheck/default.nix
> @@ -42,6 +37,16 @@ stdenv.mkDerivation rec {
>      cp cppcheck.1 $man/share/man/man1/cppcheck.1

Good idea, I've updated it.
