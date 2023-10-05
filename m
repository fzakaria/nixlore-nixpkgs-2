From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activate-linux: unstable-2022-05-22 -> 1.1.0
Date: Thu, 05 Oct 2023 18:47:04 +0000
Message-ID: <259189.rc1347839196@nixpkgs.nixlore.dev>
In-Reply-To: <259189.rc1347788780@nixpkgs.nixlore.dev>
References: <259189@nixpkgs.nixlore.dev> <259189.rc1347788780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259189#discussion_r1347839196
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/activate-linux/default.nix b/pkgs/applications/misc/activate-linux/default.nix
> @@ -24,19 +27,38 @@ stdenv.mkDerivation rec {
>    ];

it's not in the dependencies in the README but it's in the source code I guess.
