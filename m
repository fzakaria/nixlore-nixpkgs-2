From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Fri, 13 Jan 2023 12:53:57 +0000
Message-ID: <209769.rc1069406647@nixpkgs.nixlore.dev>
In-Reply-To: <209769.patch.268feffcaac9@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.patch.268feffcaac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1069406647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    description = "Query dlna media servers";
> +    longDescription = ''
> +      A bash script that allows simple interactions with [DLNA] media servers.
> +      It is a light-weight, CLI alternative to [VLC], [Kodi], and other players.
> +
> +      [DLNA]: https://en.wikipedia.org/wiki/Digital_Living_Network_Alliance
> +      [Kodi]: https://kodi.tv/
> +      [VLC]: https://www.videolan.org/vlc/

I am not sure if the longDescription is actual markdown. It could also be that it is just written as is into the result.
