From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdr: 2.4.4 -> 2.4.6
Date: Tue, 29 Dec 2020 07:45:19 +0000
Message-ID: <107844.rc549603113@nixpkgs.nixlore.dev>
In-Reply-To: <107844.rc549512868@nixpkgs.nixlore.dev>
References: <107844@nixpkgs.nixlore.dev> <107844.rc549512868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107844#discussion_r549603113
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
> @@ -5,12 +5,12 @@
> [...]
> -  version = "2.4.4";
> +  version = "2.4.6";
>  
>    src = fetchgit {
>      url = "git://git.tvdr.de/vdr.git";
> -    rev = "V20404";
> -    sha256 = "1fzghnp5mpcwn3a3fyk3w8h15z4f2cnc75247kvxj1c9069mgnwa";
> +    rev = "V20406";

This format is unusual, which function to have in mind?
