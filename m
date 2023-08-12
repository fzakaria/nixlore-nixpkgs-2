From: "mahmoudajawad" <mahmoudajawad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: androidenv with option "composeAndroidPackages.cmdLineToolsVersion = "10.0-rc04""
Date: Sat, 12 Aug 2023 15:57:11 +0000
Message-ID: <247436.c1675975419@nixpkgs.nixlore.dev>
In-Reply-To: <247436@nixpkgs.nixlore.dev>
References: <247436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247436#issuecomment-1675975419
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hadilq, thanks for instructions.

I've been trying your suggestion (changing `nixpkgs` value in `flake` file), however, building has been stuck since early hours of morning at step of downloading Android Studio:
![image](https://github.com/NixOS/nixpkgs/assets/316734/ec4ea195-9740-4d47-a011-6bb92afbdf9c)

My internet connection is very good and stable, however, building continues to get stuck at this step, or, fail.

Any suggestions?
