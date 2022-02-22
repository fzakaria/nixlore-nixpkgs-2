From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy27_prebuilt: don't depend on openssl_1_0_2
Date: Tue, 22 Feb 2022 15:07:20 +0000
Message-ID: <161311.c1047891663@nixpkgs.nixlore.dev>
In-Reply-To: <161311@nixpkgs.nixlore.dev>
References: <161311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161311#issuecomment-1047891663
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

didn't try that, but I only modified `pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix`, which I assume isn't used by the 3.x prebuilts.
