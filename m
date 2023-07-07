From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hercules-ci-agent: nixPackage 2.14 -> 2.16, haskellPackages.{cachix,hercules-ci-agent}: fix build
Date: Fri, 07 Jul 2023 23:43:04 +0000
Message-ID: <240532.c1626365907@nixpkgs.nixlore.dev>
In-Reply-To: <240532@nixpkgs.nixlore.dev>
References: <240532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240532#issuecomment-1626365907
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `haskellPackages.hercules-ci-agent` doesn't appear to build because it depends on `cachix`, which is currently broken. Would you be able to fix `cachix`?

I don't have prior experience with that, but I can give it a try!

update: looks like it's an error with the Haskell code? If so then I can't really do much about it as I don't know Haskell.

cc. @domenkozar
