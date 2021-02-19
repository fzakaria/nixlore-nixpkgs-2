From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Fri, 19 Feb 2021 15:32:53 +0000
Message-ID: <93401.rc579272328@nixpkgs.nixlore.dev>
In-Reply-To: <93401.rc578362795@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.rc578362795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r579272328
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config

That warnings originated in mbrola, which already has been fixed.
