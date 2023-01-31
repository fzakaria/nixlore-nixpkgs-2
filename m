From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add service to propagate status of activationScripts
Date: Tue, 31 Jan 2023 17:39:18 +0000
Message-ID: <208942.c1410800868@nixpkgs.nixlore.dev>
In-Reply-To: <208942@nixpkgs.nixlore.dev>
References: <208942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208942#issuecomment-1410800868
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess when we at some point(?) get systemd in stage-1, we'd implement activationScripts as a systemd service and this won't be needed anymore?

We have that though! https://github.com/NixOS/nixpkgs/pull/164943
