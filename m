From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher fails to launch Minecraft due to java not finding GLIBC
Date: Sat, 25 Feb 2023 15:50:22 +0000
Message-ID: <218221.c1445146486@nixpkgs.nixlore.dev>
In-Reply-To: <218221@nixpkgs.nixlore.dev>
References: <218221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218221#issuecomment-1445146486
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried running a 1.19.3 profile on latest unstable and launched it successfully, however I've noticed a difference between prismlauncher on my system and on yours: I'm using `/nix/store/yza81ww9hc8rzfdachdy4fi4w0ppy8i5-openjdk-17.0.5+8/bin/java` whereas yours is 17.0.3 

Please may you send me a screenshot of what happens if you go into prismlauncher's `settings > java` and press autodetect, that way I can see what java versions prism can see.
Also, is this a new install or have you had prism working before on this system?

Thanks very much!
