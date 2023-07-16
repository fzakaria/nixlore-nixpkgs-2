From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: fix package testing
Date: Sun, 16 Jul 2023 23:41:38 +0000
Message-ID: <242575.c1637218316@nixpkgs.nixlore.dev>
In-Reply-To: <242575@nixpkgs.nixlore.dev>
References: <242575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242575#issuecomment-1637218316
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tell you the built inputs and check inputs

[Agreed](https://github.com/NixOS/nixpkgs/compare/2b581781fc4406f5920a6afe7b247c07dfa444ac..b406d7e742ce124bd3921fcff7bd1299bd8a1411), this gets us one step closer to normalized internal interfaces (i.e. testing in separate drv in the far distant future).
