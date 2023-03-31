From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Fri, 31 Mar 2023 10:48:10 +0000
Message-ID: <223827.c1491728337@nixpkgs.nixlore.dev>
In-Reply-To: <223827@nixpkgs.nixlore.dev>
References: <223827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223827#issuecomment-1491728337
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes hls build, but I probably did things the wrong way, like putting a global override on ghcide deps in Nix code?
So fyi this builds: https://github.com/NixOS/nixpkgs/compare/haskell-updates...hercules-ci:nixpkgs:haskell-updates-hls?expand=1
