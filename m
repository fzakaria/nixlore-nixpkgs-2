From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP filament: init at 1.15.0
Date: Wed, 08 Dec 2021 15:39:48 +0000
Message-ID: <149648.c988925100@nixpkgs.nixlore.dev>
In-Reply-To: <149648@nixpkgs.nixlore.dev>
References: <149648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149648#issuecomment-988925100
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra evaluation fails with `pkgs/development/libraries/filament/default.nix:1:1 called without required argument 'clang11Stdenv'` but this evaluates and builds just fine on my machine.
