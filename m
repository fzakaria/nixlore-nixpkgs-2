From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcs: 5.9.4 -> 5.10.0
Date: Thu, 10 Jun 2021 11:58:37 +0000
Message-ID: <112014.c858558792@nixpkgs.nixlore.dev>
In-Reply-To: <112014@nixpkgs.nixlore.dev>
References: <112014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112014#issuecomment-858558792
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see a lot of commits after the 5.10.0 release that address build issues on NixOS at upstream's git log, for instance:

I assume this is because Hydra [provides CI to various GNU projects](https://hydra.nixos.org/project/gnu), including rcs.  We don't often have contact with most of the maintainers of these projects, except when something breaks, IME.
