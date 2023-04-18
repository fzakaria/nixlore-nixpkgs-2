From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.6.9 -> 0.6.10
Date: Tue, 18 Apr 2023 13:08:35 +0000
Message-ID: <226658.c1513104316@nixpkgs.nixlore.dev>
In-Reply-To: <226658@nixpkgs.nixlore.dev>
References: <226658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226658#issuecomment-1513104316
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on aarch64-linux and the included player can play a basic MOD file. OfBorg Darwin build times out in LLVM, I'll try to test at least `libopenmpt` and some reverse dependency on x86_64-darwin later.

Stable is on same minor version, so backporting.
