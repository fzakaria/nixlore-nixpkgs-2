From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu-2.1.2: build failure on aarch64-darwin, curses.h not found
Date: Thu, 10 Nov 2022 16:17:52 +0000
Message-ID: <200273.c1310543153@nixpkgs.nixlore.dev>
In-Reply-To: <200273@nixpkgs.nixlore.dev>
References: <200273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200273#issuecomment-1310543153
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll update my device to macOS 13 tonight, currently it's still running 12.x. I don't know whether our Hydra darwin builders already use macOS 13 as a base and whether that makes a difference.

I am running from nixpkgs commit bc5ad970780580ec272b3a6bc5f9bddf4e250d3c.
