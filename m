From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When installing xetex (in TeXLive) the font cache is not initialized properly
Date: Thu, 15 Oct 2020 17:33:39 +0000
Message-ID: <100086.c709479781@nixpkgs.nixlore.dev>
In-Reply-To: <100086@nixpkgs.nixlore.dev>
References: <100086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100086#issuecomment-709479781
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://discourse.nixos.org/t/fonts-in-nix-installed-packages-on-a-non-nixos-system/5871/7 it seems the magic variable is FONTCONFIG_FILE.

@StefanSchroeder  any luck trying it out?
