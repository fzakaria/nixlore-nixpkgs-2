From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: unstable-2019-07-25 -> 0.8.0
Date: Tue, 20 Oct 2020 21:18:08 +0000
Message-ID: <99021.rc508845638@nixpkgs.nixlore.dev>
In-Reply-To: <99021.rc500078047@nixpkgs.nixlore.dev>
References: <99021@nixpkgs.nixlore.dev> <99021.rc500078047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99021#discussion_r508845638
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcbor/default.nix b/pkgs/development/libraries/libcbor/default.nix
> @@ -1,14 +1,17 @@
> -{ stdenv, fetchFromGitHub, cmake, cmocka }:

Reverted the style changes in 33c65031f1f807763059b85588245d5eb9174a52
