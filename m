From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Thu, 11 Nov 2021 02:32:38 +0000
Message-ID: <144627.c965935875@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-965935875
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good way to reproduce the environment Hydra uses for macOS builds? I've been frequently seeing different errors from Hydra & cases where I can build the package locally, but where Hydra fails (eg. `python3Packages.pygls`, `texlab`, `minetest`, ...).

I have sand-boxing enabled, but that's probably not enough?
