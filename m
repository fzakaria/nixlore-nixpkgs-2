From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.path-io: Instability in cabal2nix hash?
Date: Sun, 14 Jun 2020 02:07:29 +0000
Message-ID: <90255.c643707349@nixpkgs.nixlore.dev>
In-Reply-To: <90255@nixpkgs.nixlore.dev>
References: <90255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90255#issuecomment-643707349
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look I found another one: https://hydra.nixos.org/build/121987976/nixlog/1

Note how it fails with the same hash. I guess 0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73 is the empty file or something like that?
