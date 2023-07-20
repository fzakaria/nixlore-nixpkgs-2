From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: remove noop override
Date: Thu, 20 Jul 2023 20:02:30 +0000
Message-ID: <239666.c1644524561@nixpkgs.nixlore.dev>
In-Reply-To: <239666@nixpkgs.nixlore.dev>
References: <239666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239666#issuecomment-1644524561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I suggest keeping libdeltachat on the same version as what deltachat-desktop requires, if compatibility is a concern

That would mean e.g. not having an up-to-date `python3.pkgs.deltachat`.
