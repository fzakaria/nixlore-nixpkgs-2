From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.preprocess-cancellation: fix build
Date: Mon, 02 May 2022 19:16:52 +0000
Message-ID: <171200.c1115267049@nixpkgs.nixlore.dev>
In-Reply-To: <171200@nixpkgs.nixlore.dev>
References: <171200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171200#issuecomment-1115267049
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the synonyms listed under https://peps.python.org/pep-0621/#version don't work?

I think those are mentioned as background for standardization. Setuptools understands its own `[tool.setuptools]` in previous versions.
