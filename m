From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't launch anymore: libGL errors
Date: Tue, 20 Jul 2021 22:21:33 +0000
Message-ID: <130861.c883745018@nixpkgs.nixlore.dev>
In-Reply-To: <130861@nixpkgs.nixlore.dev>
References: <130861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130861#issuecomment-883745018
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens when using the mesa version from current nixpkgs-unstable branch so: https://github.com/NixOS/nixpkgs/tree/1441fa74d213d7cc120d9d7d49e540c1fc59bc58
or maybe from using a mesa version different from the nixos one (I was doing an override of mesa).
