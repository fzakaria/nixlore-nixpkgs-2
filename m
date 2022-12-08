From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-eeprom: 2022.04.26-138a1 -> 2022.12.07-138a1
Date: Thu, 08 Dec 2022 08:27:53 +0000
Message-ID: <204682.rc1043058802@nixpkgs.nixlore.dev>
In-Reply-To: <204682.patch.319e89124f45@nixpkgs.nixlore.dev>
References: <204682@nixpkgs.nixlore.dev> <204682.patch.319e89124f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204682#discussion_r1043058802
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
> @@ -3,13 +3,13 @@
>  }:
>  stdenvNoCC.mkDerivation rec {
>    pname = "raspberrypi-eeprom";
> -  version = "2022.04.26-138a1";
> +  version = "2022.11.25-138a1";

```suggestion
  version = "2022.12.07-138a1";
```
