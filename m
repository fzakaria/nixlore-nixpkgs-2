From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdeApplications: 20.08.1 -> 20.08.2
Date: Thu, 29 Oct 2020 05:32:16 +0000
Message-ID: <101906.rc513986403@nixpkgs.nixlore.dev>
In-Reply-To: <101906.rc513444911@nixpkgs.nixlore.dev>
References: <101906@nixpkgs.nixlore.dev> <101906.rc513444911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101906#discussion_r513986403
X-GitHub-Login: peterhoeg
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

Fixed separately
