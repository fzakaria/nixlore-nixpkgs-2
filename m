From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-web: init at 0.6.1, nixos/etesync-web: init module and test
Date: Tue, 20 Jul 2021 08:22:41 +0000
Message-ID: <130680.c883200925@nixpkgs.nixlore.dev>
In-Reply-To: <130680@nixpkgs.nixlore.dev>
References: <130680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130680#issuecomment-883200925
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be very reluctant to accept 24k new lines for a single package.

Thats not really fair, the standard way to package yarn2nix without IFD involves committing the lockfile and yarn2nix output. I'm just followed the standard, your concern is more about nixpkgs semantics itself.
