From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nheko: 0.8.1 -> 0.8.2
Date: Sun, 09 May 2021 09:43:03 +0000
Message-ID: <119962.rc628864403@nixpkgs.nixlore.dev>
In-Reply-To: <119962.rc619842391@nixpkgs.nixlore.dev>
References: <119962@nixpkgs.nixlore.dev> <119962.rc619842391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119962#discussion_r628864403
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -47,7 +46,6 @@ mkDerivation rec {
>  
>    buildInputs = [
>      nlohmann_json
> -    tweeny

/cc @ekleog @fpletz

but maybe it was already included tranitively
