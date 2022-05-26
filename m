From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qjson: qt4 -> qt5, clementine: build without qt4 & remove libechonest
Date: Thu, 26 May 2022 01:46:44 +0000
Message-ID: <174646.c1138054857@nixpkgs.nixlore.dev>
In-Reply-To: <174646@nixpkgs.nixlore.dev>
References: <174646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174646#issuecomment-1138054857
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also have 1efe4e7 and 428c48e if you’d like those.

We might as well, thanks!

> The only thing that depends on libechonest in nixpkgs is clementine, which does not actually
> appear do depend on it.

clementine dropped it back in 2019:  <https://github.com/clementine-player/Clementine/pull/6263>
