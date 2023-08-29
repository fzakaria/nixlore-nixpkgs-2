From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-box: 7.0.1 -> 7.1.1
Date: Tue, 29 Aug 2023 14:47:34 +0000
Message-ID: <251792.c1697593251@nixpkgs.nixlore.dev>
In-Reply-To: <251792@nixpkgs.nixlore.dev>
References: <251792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251792#issuecomment-1697593251
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like upstream dropped support for Python 3.7, can we update the disabled attribute?

Thanks for checking.

> According to https://github.com/cdgriffith/Box/blob/master/requirements-dev.txt, can we try to build using cython_3?

Seems to work.
