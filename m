From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] autoconf: 2.69 -> 2.70
Date: Thu, 31 Dec 2020 10:56:20 +0000
Message-ID: <106663.c752923909@nixpkgs.nixlore.dev>
In-Reply-To: <106663@nixpkgs.nixlore.dev>
References: <106663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106663#issuecomment-752923909
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I consider being able to build a minimal nixos image for aarch64,
> from a x86_64 workstation somewhat important.

I agree -- I was trying to be careful about failures, but assumed that
Hydra would test everything important.  Would it be feasible to have
that as something Hydra would test?
