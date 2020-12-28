From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Mon, 28 Dec 2020 19:00:10 +0000
Message-ID: <102668.c751829622@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#issuecomment-751829622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102668` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- mdpo (python38Packages.mdpo)
- python37Packages.mdpo
- python37Packages.pymd4c
- python38Packages.pymd4c

python38Packages.pymd4c.log
187:Ran 0 tests in 0.000s

python37Packages.pymd4c.log
187:Ran 0 tests in 0.000s

Add ``doCheck = false;`` and pythonImportsCheck.
