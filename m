From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl_lock: fix darwin build
Date: Wed, 12 May 2021 19:54:00 +0000
Message-ID: <122689.c840055224@nixpkgs.nixlore.dev>
In-Reply-To: <122689@nixpkgs.nixlore.dev>
References: <122689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122689#issuecomment-840055224
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I'll work on it. We can also add a `--no-cov` flag [docs](https://pytest-cov.readthedocs.io/en/latest/config.html#reference) to override the setup.cfg file.
