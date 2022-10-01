From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.10.3 -> 1.11.0; libretro: unstable-2022-04-21 -> unstable-2022-10-01
Date: Sat, 01 Oct 2022 16:41:16 +0000
Message-ID: <193939.rc985119957@nixpkgs.nixlore.dev>
In-Reply-To: <193939.rc985119873@nixpkgs.nixlore.dev>
References: <193939@nixpkgs.nixlore.dev> <193939.rc985119873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193939#discussion_r985119957
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -364,6 +364,17 @@ with lib.maintainers; {
>      shortName = "Kodi";
>    };
>  
> +  libretro = {
> +    members = [
> +      aanderse

Pinging @edwtjo and @MP2E too, I added you both to this team since you're already maintainers of both the RetroArch and libretro packages. If you don't want to be here just give me a call.
