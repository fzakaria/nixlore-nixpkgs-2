From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] syncthing: 1.20.2 -> 1.20.3
Date: Tue, 05 Jul 2022 13:32:40 +0000
Message-ID: <180232.c1175066000@nixpkgs.nixlore.dev>
In-Reply-To: <180232@nixpkgs.nixlore.dev>
References: <180232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180232#issuecomment-1175066000
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builds and nixos tests pass (`nix-build -A nixosTests.syncthing -A nixosTests.syncthing-init -A nixosTests.syncthing-relay`).
