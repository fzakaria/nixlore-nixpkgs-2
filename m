From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: Add to pythonPackages
Date: Fri, 03 Jun 2022 19:12:15 +0000
Message-ID: <175770.rc889262237@nixpkgs.nixlore.dev>
In-Reply-To: <175770.rc889243564@nixpkgs.nixlore.dev>
References: <175770@nixpkgs.nixlore.dev> <175770.rc889243564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175770#discussion_r889262237
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
> @@ -0,0 +1,27 @@
> +{ vapoursynth, cython, buildPythonPackage }:
> +buildPythonPackage {

I was also thinking this but I thought it was too nitpicky :laughing:
