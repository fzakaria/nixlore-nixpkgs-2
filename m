From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux.stdenv: revert gcc11 update for x86_64-linux
Date: Mon, 30 May 2022 00:18:40 +0000
Message-ID: <175319.r988682248@nixpkgs.nixlore.dev>
In-Reply-To: <175319@nixpkgs.nixlore.dev>
References: <175319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175319#pullrequestreview-988682248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We will always leave unmaintained software behind every now and then. A stdenv compiler bump is one of these occasions and I'm opposed to reverting this bump on a whim.
