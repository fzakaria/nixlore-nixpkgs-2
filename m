From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.validphys2: add missing dependencies
Date: Tue, 07 Jun 2022 19:53:10 +0000
Message-ID: <176734.c1149100562@nixpkgs.nixlore.dev>
In-Reply-To: <176734@nixpkgs.nixlore.dev>
References: <176734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176734#issuecomment-1149100562
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we ask upstream to specify `install_requires` and `extras_require` in `setup.py`?

We could, although they don't seem to be interested in supporting anything other than conda.
