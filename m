From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-timeout: 1.3.3 -> 1.4.2
Date: Thu, 29 Oct 2020 15:59:17 +0000
Message-ID: <97621.c718850259@nixpkgs.nixlore.dev>
In-Reply-To: <97621@nixpkgs.nixlore.dev>
References: <97621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97621#issuecomment-718850259
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a lot of issues reviewing dask, their test framework usually fails if i give it > ~10 cores. I give it 32.

Which is weird for a framework which is focused on distributed compute.
