From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Sun, 28 Feb 2021 01:08:58 +0000
Message-ID: <114523.rc584213346@nixpkgs.nixlore.dev>
In-Reply-To: <114523.rc584150475@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.rc584150475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584213346
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,85 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +

The spaces were meant to categorize the dependencies (see comment below)
