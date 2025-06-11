From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of $NIX_BUILD_TOP considered harmful
Date: Wed, 11 Jun 2025 18:27:52 +0000
Message-ID: <189691.c2963784984@nixpkgs.nixlore.dev>
In-Reply-To: <189691@nixpkgs.nixlore.dev>
References: <189691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189691#issuecomment-2963784984
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on this, is there a consistent way to get the build directory other than `NIX_BUILD_TOP`? For example, is `TMPDIR` always equivalent?
