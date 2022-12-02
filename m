From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python{27,310}Packages.ciso8601: remove unittest2, break on Python 2
Date: Fri, 02 Dec 2022 02:05:11 +0000
Message-ID: <203984.c1334671662@nixpkgs.nixlore.dev>
In-Reply-To: <203984@nixpkgs.nixlore.dev>
References: <203984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203984#issuecomment-1334671662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This involves temporarily breaking `ciso8601` on Python 2.7 unless the next version is released. I believe this is an acceptable trade-off for this package, given the desire in nixpkgs to stop special casing for Python 2.

Thats fine, we didn't care in the past month for similar cases much.
