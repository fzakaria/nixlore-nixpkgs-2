From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk*: out-of-date, openjfk*: change `openjfk` to long-term support upstream
Date: Wed, 07 Dec 2022 23:23:31 +0000
Message-ID: <204997.c1341732416@nixpkgs.nixlore.dev>
In-Reply-To: <204997@nixpkgs.nixlore.dev>
References: <204997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204997#issuecomment-1341732416
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/205059 will refactor our `openjdk` derivations to not bundle `openjfx` by default anymore.

Once merged I will work in bumping the `openjdk` derivations. There are lots of things to update there.
