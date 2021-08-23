From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otpauth: 0.3.4 -> 0.3.5
Date: Mon, 23 Aug 2021 18:26:20 +0000
Message-ID: <135350.r736436360@nixpkgs.nixlore.dev>
In-Reply-To: <135350@nixpkgs.nixlore.dev>
References: <135350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135350#pullrequestreview-736436360
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The resulting binary is working as expected. Built with `nix-build -A otpauth https://github.com/r-ryantm/nixpkgs/archive/e34d1a36a8cece3042c5288b02656d7342ca5266.tar.gz` under:

- OpenSUSE Leap 15.3 - x86_64
- Mac OS X 11.5.2 - x86_64 (with Rosetta)

Reviewed-by: ereslibre <ereslibre@users.noreply.github.com>
