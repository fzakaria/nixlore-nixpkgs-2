From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: Fix build error on AVX platform
Date: Mon, 07 Nov 2022 18:43:31 +0000
Message-ID: <200003.c1306034991@nixpkgs.nixlore.dev>
In-Reply-To: <200003@nixpkgs.nixlore.dev>
References: <200003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200003#issuecomment-1306034991
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Who is we in that case? If you're overriding the package downstream, can't you also apply the patch downstream? The package in nixpkgs builds fine on my Zen 3 machine.
