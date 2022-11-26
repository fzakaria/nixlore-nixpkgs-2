From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use enableFeature instead of "inlining" it
Date: Sat, 26 Nov 2022 23:30:14 +0000
Message-ID: <202629.c1328131261@nixpkgs.nixlore.dev>
In-Reply-To: <202629@nixpkgs.nixlore.dev>
References: <202629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202629#issuecomment-1328131261
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this reuses and existing function it certainly does not improve readability, so I'm not convinced.
