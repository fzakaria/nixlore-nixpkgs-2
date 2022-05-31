From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [22.05] backport python39Packages.numba-scipy: update stale substituteInPlace
Date: Tue, 31 May 2022 23:12:50 +0000
Message-ID: <175286.c1142722971@nixpkgs.nixlore.dev>
In-Reply-To: <175286@nixpkgs.nixlore.dev>
References: <175286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175286#issuecomment-1142722971
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just gets SIGILL on older x86_64 models, nothing we can do about that. Works on my desktop.
