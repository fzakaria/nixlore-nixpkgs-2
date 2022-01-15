From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.grandalf: 0.6 -> 0.7, dvc: 0.24.3 -> 2.9.3
Date: Sat, 15 Jan 2022 22:55:37 +0000
Message-ID: <155094.c1013767279@nixpkgs.nixlore.dev>
In-Reply-To: <155094@nixpkgs.nixlore.dev>
References: <155094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155094#issuecomment-1013767279
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review ... --package-regex="python39"` passes on macos 10.15 (everything python 3.10 seems broken on macos at the moment)

`nixpkgs-review` on nixos x86_64 and aarch64, only `python310Packages.scmrepo` fails
