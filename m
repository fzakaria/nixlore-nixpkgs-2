From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonImportsCheck` doesn't work with nonstandard `installPhase`
Date: Fri, 03 Jun 2022 05:37:30 +0000
Message-ID: <175227.c1145602358@nixpkgs.nixlore.dev>
In-Reply-To: <175227@nixpkgs.nixlore.dev>
References: <175227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175227#issuecomment-1145602358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is probably no harm in having multiple phases set `$PYTHONPATH`.
