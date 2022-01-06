From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage/mkYarnModules has no documentation
Date: Thu, 06 Jan 2022 02:35:16 +0000
Message-ID: <95821.c1006237261@nixpkgs.nixlore.dev>
In-Reply-To: <95821@nixpkgs.nixlore.dev>
References: <95821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95821#issuecomment-1006237261
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two also have bad defaults that easily lead to IFD.

https://github.com/NixOS/nixpkgs/blob/b29beb8e024c69630348ece6f332cf896fc0b828/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L245
