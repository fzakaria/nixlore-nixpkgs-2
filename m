From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improvement items for release process
Date: Tue, 08 Sep 2020 02:43:19 +0000
Message-ID: <97405.c688586357@nixpkgs.nixlore.dev>
In-Reply-To: <97405@nixpkgs.nixlore.dev>
References: <97405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97405#issuecomment-688586357
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should the changes to the release notes not be on the release branch (so we don't have to forward port them separately?)

Honestly, that sounds like a good idea to me -- as long as backporting it isn't forgotten :P

---

Also +1 on the inclusion of various scripts to ease the process -- maybe in `nixos/maintainers/scripts/release/*` (or `/release-managers/*`)?
