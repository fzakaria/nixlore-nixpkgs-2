From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snitun: 0.21.0 -> 0.27.0
Date: Wed, 09 Jun 2021 20:52:41 +0000
Message-ID: <126279.c858092509@nixpkgs.nixlore.dev>
In-Reply-To: <126279@nixpkgs.nixlore.dev>
References: <126279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126279#issuecomment-858092509
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many tests `snitun` tests fail for me on macos 10.15. Judging from https://github.com/NabuCasa/snitun/issues/61 it doesn't look like anyone's ever really tested this package on macos and it's not known whether it works. Perhaps we should disable it?
