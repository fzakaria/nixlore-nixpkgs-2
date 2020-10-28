From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdeApplications: 20.08.1 -> 20.08.2
Date: Wed, 28 Oct 2020 13:33:12 +0000
Message-ID: <101906.rc513444911@nixpkgs.nixlore.dev>
In-Reply-To: <101906.r518661302@nixpkgs.nixlore.dev>
References: <101906@nixpkgs.nixlore.dev> <101906.r518661302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101906#discussion_r513444911
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdenlive.nix b/pkgs/applications/kde/kdenlive.nix
> @@ -65,7 +65,7 @@ mkDerivation {
>      qtwebkit
>      shared-mime-info
>      libv4l
> -    ffmpeg-full
> +    ffmpeg

Could we link to an issue saying ffmpeg-full is broken?
