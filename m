From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] dolibarr: 16.0.1 -> 16.0.3
Date: Sun, 04 Dec 2022 15:31:06 +0000
Message-ID: <204478.c1336440939@nixpkgs.nixlore.dev>
In-Reply-To: <204478@nixpkgs.nixlore.dev>
References: <204478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204478#issuecomment-1336440939
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.dolibarr` already, if not broken, flaky, on nixos x86_64, but pass on aarch64-linux strangely.

Otherwise `nixpkgs-review` happy, nixos x86_64 & aarch64-linux.
