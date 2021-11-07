From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nassl: improve overridden openssl versions
Date: Sun, 07 Nov 2021 00:33:20 +0000
Message-ID: <144939.c962530033@nixpkgs.nixlore.dev>
In-Reply-To: <144939@nixpkgs.nixlore.dev>
References: <144939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144939#issuecomment-962530033
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada What macos version is this? Does it build from master on this machine?

10.15.

`master` fails while trying to apply a patch (I assume on `openssl`). Error log: http://ix.io/3Efp.
