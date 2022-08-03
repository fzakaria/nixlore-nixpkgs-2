From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: merge `/bin` into `/usr`
Date: Wed, 03 Aug 2022 21:07:19 +0000
Message-ID: <185040.c1204484289@nixpkgs.nixlore.dev>
In-Reply-To: <185040@nixpkgs.nixlore.dev>
References: <185040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185040#issuecomment-1204484289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fully agreeing with alyssais and NickCao.

This just fixes a warning from systemd which AFAIK does not even apply to us. If we want to do something about the warning I would rather disable it.
