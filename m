From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound service broken
Date: Mon, 28 Jun 2021 13:06:12 +0000
Message-ID: <128463.c869667719@nixpkgs.nixlore.dev>
In-Reply-To: <128463@nixpkgs.nixlore.dev>
References: <128463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128463#issuecomment-869667719
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure that `services.unbound.package` is `pkgs.unbound-with-systemd`? It should be the default on 21.05, but you may have changed it.

Uh oh yeah I checked and I did set it I'm very sorry!
