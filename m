From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kristall: fix build on darwin
Date: Thu, 18 Nov 2021 21:51:10 +0000
Message-ID: <146531.c973301105@nixpkgs.nixlore.dev>
In-Reply-To: <146531@nixpkgs.nixlore.dev>
References: <146531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146531#issuecomment-973301105
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl What is wrong with `libsForQt5.mkDerivation`?

It's not composable, so I'd love to see it deprecated.
