From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unbound: optionally support DNS-over-HTTPS
Date: Mon, 08 Feb 2021 03:16:15 +0000
Message-ID: <108151.c774837789@nixpkgs.nixlore.dev>
In-Reply-To: <108151@nixpkgs.nixlore.dev>
References: <108151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108151#issuecomment-774837789
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good. 

Are you possibly interested in adding a small test case to the existing `nixos/tests/unbound.nix`? This would help us validate the functionality of this feature going forward.
