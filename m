From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clldutils: 3.5.4 -> 3.6.0
Date: Sat, 12 Dec 2020 16:52:43 +0000
Message-ID: <106757.c743783174@nixpkgs.nixlore.dev>
In-Reply-To: <106757@nixpkgs.nixlore.dev>
References: <106757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106757#issuecomment-743783174
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tts` package fails, I'm investigating.

Result of `nixpkgs-review pr 106757` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- tts

  9 packages built:

- python37Packages.clldutils
- python37Packages.phonemizer
- python37Packages.segments
- python38Packages.clldutils
- python38Packages.phonemizer
- python38Packages.segments
- python39Packages.clldutils
- python39Packages.phonemizer
- python39Packages.segments
