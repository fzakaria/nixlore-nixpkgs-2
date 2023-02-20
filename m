From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libopusfile not found on lutris
Date: Mon, 20 Feb 2023 07:23:11 +0000
Message-ID: <198581.c1436472526@nixpkgs.nixlore.dev>
In-Reply-To: <198581@nixpkgs.nixlore.dev>
References: <198581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198581#issuecomment-1436472526
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm. Installing `pkgs.opusfile.dev` did not help, even though the `nixos-rebuild` output includes the following line:

> copying path '/nix/store/14xbh9v6bmf3znpbblnldhm9kkqnhnb5-libopus-1.3.1-dev' from 'https://cache.nixos.org'...
