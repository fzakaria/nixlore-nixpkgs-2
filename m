From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages.staging fails to build
Date: Sun, 22 May 2022 10:55:10 +0000
Message-ID: <170946.c1133869386@nixpkgs.nixlore.dev>
In-Reply-To: <170946@nixpkgs.nixlore.dev>
References: <170946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170946#issuecomment-1133869386
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the binutils fix is part of the final staging-next iteration for 22.05 I think it would be important to have `enableParallelBuilding` reenabled on 22.05.
