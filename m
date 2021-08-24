From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.poetry: 1.1.7 -> 1.1.8
Date: Tue, 24 Aug 2021 21:16:15 +0000
Message-ID: <135502.r737700914@nixpkgs.nixlore.dev>
In-Reply-To: <135502@nixpkgs.nixlore.dev>
References: <135502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135502#pullrequestreview-737700914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> That said it ends up being a very big rebuild and it leaves me wondering if pylint intentionally was out of date?

It was probably just forgotten because it requires multiple package updates.

Please split each package update into its own commit.
