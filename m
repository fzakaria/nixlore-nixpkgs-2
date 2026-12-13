From: "awlancs" <awlancs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/decklink: fails to build with missing .cer files
Date: Sun, 13 Dec 2026 14:26:16 +0000
Message-ID: <597694.c7674056316@nixpkgs.nixlore.dev>
In-Reply-To: <597694@nixpkgs.nixlore.dev>
References: <597694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597694#issuecomment-7674056316
X-GitHub-Login: awlancs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm, updating my flake to use https://github.com/NixOS/nixpkgs/commit/eaef75c3d7ed12c9fc04ee3a964404ec44e4fde6 has fixed my issues. looking forward to seeing this land in 26.11 properly at some point soon ❤️
