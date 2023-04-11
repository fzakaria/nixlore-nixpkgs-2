From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacup: init at 1.1.0
Date: Tue, 11 Apr 2023 16:56:11 +0000
Message-ID: <224420.rc1163096485@nixpkgs.nixlore.dev>
In-Reply-To: <224420@nixpkgs.nixlore.dev>
References: <224420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224420#discussion_r1163096485
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pacup/default.nix b/pkgs/development/python-modules/pacup/default.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  poetry2nix,
> +  python,
> +  fetchFromGitHub,
> +  fetchurl,

no longer needed
