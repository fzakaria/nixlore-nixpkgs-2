From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.wlrobs: unstable (6f51 -> f71f)
Date: Wed, 12 Oct 2022 10:19:37 +0000
Message-ID: <195029.rc993273968@nixpkgs.nixlore.dev>
In-Reply-To: <195029.rc992550316@nixpkgs.nixlore.dev>
References: <195029@nixpkgs.nixlore.dev> <195029.rc992550316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195029#discussion_r993273968
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
> @@ -5,12 +5,12 @@
>  
>  stdenv.mkDerivation {
>    pname = "wlrobs";
> -  version = "unstable-2021-05-13";
> +  version = "unstable-2022-10-06";
>  
>    src = fetchhg {
>      url = "https://hg.sr.ht/~scoopta/wlrobs";

Thanks for the feedback, done 👍🏻
