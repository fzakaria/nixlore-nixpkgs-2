From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Mon, 27 Nov 2023 12:13:22 +0000
Message-ID: <243476.r1750279771@nixpkgs.nixlore.dev>
In-Reply-To: <243476@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#pullrequestreview-1750279771
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] module path fits the guidelines
- [x] module tests succeed on x86_64-liinux
- [x] options have appropriate types
- [x] options have default
- [x] options have example
- [x] options have descriptions
- [x] No unneeded package is added to `environment.systemPackages`
- [x] `meta.maintainers` is set
- [ ] module documentation is declared in `meta.doc`
    * small internal module, not really needed. I consider ayatana-indicators.packages.description sufficient

Looks very good to me, just a couple of nits/questions.
