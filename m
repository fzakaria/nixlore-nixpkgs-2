From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qjson: qt4 -> qt5, clementine: build without qt4 & remove libechonest
Date: Thu, 26 May 2022 01:36:38 +0000
Message-ID: <174646.c1138049244@nixpkgs.nixlore.dev>
In-Reply-To: <174646@nixpkgs.nixlore.dev>
References: <174646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174646#issuecomment-1138049244
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have 1efe4e7353ee348d114fc77622ddcc196011636d and 428c48eda63b44b321d96b03907e6173ec855b50 if you'd like those. The only thing that depends on `libechonest` in nixpkgs is `clementine`, which does not actually appear do depend on it.
