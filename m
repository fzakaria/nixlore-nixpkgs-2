From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.dhallDirectoryToNix: add function to turn a directory of Dhall files into Nix
Date: Fri, 03 Dec 2021 05:00:57 +0000
Message-ID: <144076.c985218181@nixpkgs.nixlore.dev>
In-Reply-To: <144076@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076#issuecomment-985218181
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gabriella recently released `dhall-nixpkgs-1.0.7` to Hackage which includes the `--fixed-output-derivations` flag needed by `dhallDirectoryToNix`.

That version of `dhall-nixpkgs` should be available on `master` when https://github.com/NixOS/nixpkgs/pull/148359 has been merged in.
