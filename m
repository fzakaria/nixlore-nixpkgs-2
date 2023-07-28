From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mypy: 1.3.0 -> 1.4.1
Date: Fri, 28 Jul 2023 00:08:55 +0000
Message-ID: <244567.c1654783723@nixpkgs.nixlore.dev>
In-Reply-To: <244567@nixpkgs.nixlore.dev>
References: <244567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244567#issuecomment-1654783723
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated in fb198ee98918fde93352fe4aefeac1a71ff93e43.

As with setuptools and typing_extensions it also does not find hatchling. Nothing t worry about. I think it spawns a new environment and tries to install it from pypi.
