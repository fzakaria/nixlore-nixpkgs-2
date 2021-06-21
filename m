From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix some instances of packages not taken from buildPackages
Date: Mon, 21 Jun 2021 13:34:31 +0000
Message-ID: <127494.c865037930@nixpkgs.nixlore.dev>
In-Reply-To: <127494@nixpkgs.nixlore.dev>
References: <127494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127494#issuecomment-865037930
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pkgsCross.aarch64-multiplatform.hashable` as reported in #127232, for example.
