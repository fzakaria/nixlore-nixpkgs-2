From: "c3n21" <c3n21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `verdaccio` npm registry
Date: Tue, 29 Apr 2025 16:00:23 +0000
Message-ID: <232762.c2839441004@nixpkgs.nixlore.dev>
In-Reply-To: <232762@nixpkgs.nixlore.dev>
References: <232762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232762#issuecomment-2839441004
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need to do small research first, since might affect Docker image and not sure if is a breaking change. Anyhow future versions 7.x will start using pnpm by default so just maybe worth wait a bit.

If that's the case then I think it's not worth the hassle to package the 6.1.2 release.

Btw I checked 7.x branch but I don't see any `pnpm-lock.yml` or should I consider `master` as the future 7.x?
