From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] _7zz: 22.01 -> 23.01
Date: Wed, 23 Aug 2023 12:18:53 +0000
Message-ID: <250901.c1689860924@nixpkgs.nixlore.dev>
In-Reply-To: <250901@nixpkgs.nixlore.dev>
References: <250901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250901#issuecomment-1689860924
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If @AtnNn can test the mingw cross compile that'd be _ideal_ but I don't think we guarantee any stability for cross compiles & certainly to mingw

---

`error: undefined variable 'eclairevoyant'`

You'll need to backport your addition to maintainers or remove yourself for the 23.05 branch copy
