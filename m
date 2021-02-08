From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-multihash: 1.0.0 -> 2.0.1
Date: Mon, 08 Feb 2021 23:47:45 +0000
Message-ID: <112433.c775541472@nixpkgs.nixlore.dev>
In-Reply-To: <112433@nixpkgs.nixlore.dev>
References: <112433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112433#issuecomment-775541472
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While removing the dependency on `pytest-runner` worked fine on macOS, it did not work on Linux, so I added it back in.
@fabaff Please double-check that I implemented everything you suggested correctly.
