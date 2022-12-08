From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudioServerWrapper: inherit meta from rstudio
Date: Thu, 08 Dec 2022 16:39:06 +0000
Message-ID: <205122.c1342995271@nixpkgs.nixlore.dev>
In-Reply-To: <205122@nixpkgs.nixlore.dev>
References: <205122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205122#issuecomment-1342995271
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like not ready yet
```
nix run .\#rstudioServerWrapper 
error: unable to execute '/nix/store/ykzzr4a6gz711qwymqvl17szj1qc1hnz-RStudio-2022.07.1+554-wrapper/bin/rstudio-server': No such file or directory
nixpkgs on  nixos-unstable via 🐍 took 2m30s 
✖1 ❯ ls /nix/store/ykzzr4a6gz711qwymqvl17szj1qc1hnz-RStudio-2022.07.1+554-wrapper/bin/rstudio
ls: cannot access '/nix/store/ykzzr4a6gz711qwymqvl17szj1qc1hnz-RStudio-2022.07.1+554-wrapper/bin/rstudio': No such file or directory
```
