From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Python package set bootstrap update
Date: Sat, 15 Jul 2023 11:48:00 +0000
Message-ID: <232451.c1636744613@nixpkgs.nixlore.dev>
In-Reply-To: <232451@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451#issuecomment-1636744613
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because bootstrap should happen through the `build` and `installer` packages, instead of setuptools and pip.

But apparently I lack the energy to follow through here.
