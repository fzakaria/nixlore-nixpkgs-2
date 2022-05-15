From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add exec, eachSystem, mkApp functions
Date: Sun, 15 May 2022 08:59:13 +0000
Message-ID: <173006.c1126890152@nixpkgs.nixlore.dev>
In-Reply-To: <173006@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006#issuecomment-1126890152
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `eachSystem` function is copied from flake-utils, this allows hundreds if not thousands of flakes to remove `flake-utils` as a dependency

And here's me thinking flakes was about allowing to depend on Nix expressions outside of nixpkgs…
