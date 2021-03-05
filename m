From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] collection: format, fix cross-compile, cleanups, etc.
Date: Fri, 05 Mar 2021 15:38:07 +0000
Message-ID: <115197.rc588395867@nixpkgs.nixlore.dev>
In-Reply-To: <115197.patch.40a88de4076e@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev> <115197.patch.40a88de4076e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197#discussion_r588395867
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -165,17 +168,21 @@ in stdenv.mkDerivation rec {
>      libxml2
>      libintl
>      srt
> +<<<<<<< HEAD

Must be a `git` merge conflict artifact 😆
