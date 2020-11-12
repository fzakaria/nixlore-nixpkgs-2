From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stella: 6.3 -> 6.4
Date: Thu, 12 Nov 2020 12:26:20 +0000
Message-ID: <103556.rc522068107@nixpkgs.nixlore.dev>
In-Reply-To: <103556.patch.bcbc529b91aa@nixpkgs.nixlore.dev>
References: <103556@nixpkgs.nixlore.dev> <103556.patch.bcbc529b91aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103556#discussion_r522068107
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/stella/default.nix b/pkgs/misc/emulators/stella/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "6.4";
>  
>    src = fetchFromGitHub {
>      owner = "stella-emu";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-5rH2a/Uvi0HuyU/86y87g5FN/dunlP65+K3j0Bo+yCg=";
> +    sha256 = "0gva6pw5c1pplcf2g48zmm24h1134v0vr705rbzj4v6ifp3adrsl";

Remember to change it to the new format.

Ah, hello, @ryantm, can the bot be programmed to change this?
