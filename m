From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: init at 0.95a-RC15
Date: Thu, 30 Sep 2021 19:08:41 +0000
Message-ID: <140064.c931590244@nixpkgs.nixlore.dev>
In-Reply-To: <140064@nixpkgs.nixlore.dev>
References: <140064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140064#issuecomment-931590244
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> anonymous function at /nix/store/jzq03pnw1y5a0vgcrsjbhdrxsmqgxmqj-source/pkgs/games/starsector/default.nix:1:1 called without required argument 'alsaLib', at /nix/store/jzq03pnw1y5a0vgcrsjbhdrxsmqgxmqj-source/lib/customisation.nix:69:16

:thinking: `nix-build -A starsector` is fine on my computer.
