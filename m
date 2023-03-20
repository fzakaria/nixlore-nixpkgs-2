From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.buildPython*: allow overriding of the stdenv
Date: Mon, 20 Mar 2023 22:59:34 +0000
Message-ID: <173411.c1477058660@nixpkgs.nixlore.dev>
In-Reply-To: <173411@nixpkgs.nixlore.dev>
References: <173411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173411#issuecomment-1477058660
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try it! If it seems to work we can merge this

I did test this while working on https://github.com/NixOS/nixpkgs/pull/218265
It worked.
@FRidh expressed concerns about what implications this change may have for cross-compilation

- [ ] Test cross
