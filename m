From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm: 1.1.0-alpha.9 -> 1.1.0-alpha.10
Date: Sun, 20 Nov 2022 17:13:06 +0000
Message-ID: <200354.c1321189648@nixpkgs.nixlore.dev>
In-Reply-To: <200354@nixpkgs.nixlore.dev>
References: <200354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200354#issuecomment-1321189648
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix here to use the now required tls: https://github.com/NixOS/nixpkgs/commit/87e3369ad09744455e5e44c1604dd76850d6b360
As the snakeoil cert expired, the patch needs to be rebased upon master for the test to pass.
