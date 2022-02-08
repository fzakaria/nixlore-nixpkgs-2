From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Tue, 08 Feb 2022 20:52:53 +0000
Message-ID: <158613.c1033050747@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1033050747
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used an `m6g.metal` instance (about $2.50 an hour) for the `aarch64-linux` tests and a `c5n.metal` instance (about $4.00 an hour) for the `x86_64-linux` tests.

I'm running the tests again on `m6g.metal` and `c5n.metal` to get you the numbers on how long it'll take -- I don't remember exactly, but I thought it was less than 20 or 30 minutes.
