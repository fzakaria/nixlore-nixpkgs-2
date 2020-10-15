From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.jupyterlab-git: 0.20.0 -> 0.22.1
Date: Thu, 15 Oct 2020 13:52:44 +0000
Message-ID: <100566.c709340225@nixpkgs.nixlore.dev>
In-Reply-To: <100566@nixpkgs.nixlore.dev>
References: <100566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100566#issuecomment-709340225
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to import the `jupyterlab_git` package after building with `nix-build -A python37Packages.jupyterlab-git https://github.com/r-ryantm/nixpkgs/archive/bc9f464723fa34aef5f1382534448a814506be27.tar.gz`
