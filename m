From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry-core-1.6.1 required by poetry-1.5.1 on x86_64-darwin
Date: Tue, 11 Jul 2023 15:01:43 +0000
Message-ID: <242846.c1630995046@nixpkgs.nixlore.dev>
In-Reply-To: <242846@nixpkgs.nixlore.dev>
References: <242846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242846#issuecomment-1630995046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's poetry-core 1.6.1 that's failing to build. Try building `poetry.python.pkgs.poetry-core`.
