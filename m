From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3: 4.21.1 -> 4.22, i3-gaps: drop
Date: Tue, 03 Jan 2023 11:20:11 +0000
Message-ID: <208861.c1369654096@nixpkgs.nixlore.dev>
In-Reply-To: <208861@nixpkgs.nixlore.dev>
References: <208861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208861#issuecomment-1369654096
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also affect the [module documentation](https://github.com/NixOS/nixpkgs/blob/e2e34b131856252249b7729a86fc2cb9b77196a9/nixos/modules/services/x11/window-managers/i3.nix#L30-L38) and [removed module assertion](https://github.com/NixOS/nixpkgs/blob/e2e34b131856252249b7729a86fc2cb9b77196a9/nixos/modules/services/x11/window-managers/i3.nix#L76) for the i3 module, but I'm not sure whether or not a separate PR is warranted.
