From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Sat, 27 Jan 2024 11:00:05 +0000
Message-ID: <257535.c1913116016@nixpkgs.nixlore.dev>
In-Reply-To: <257535@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#issuecomment-1913116016
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AleXoundOS I am unable to reproduce your problem on Debian 12 using `nix run github:alexoundos/minimal-nixos-test-flake?rev=ecaf8ebcf3eb4b457744a501c279ee858f77a93d#checks.x86_64-linux.dummy-test.driver`.
