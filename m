From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] openssh: 9.3p1 -> 9.3p2
Date: Sun, 23 Jul 2023 21:38:07 +0000
Message-ID: <244540.c1646965612@nixpkgs.nixlore.dev>
In-Reply-To: <244540@nixpkgs.nixlore.dev>
References: <244540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244540#issuecomment-1646965612
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openssh` & `openssh_hpn` build happily, macos 10.15 & nixos x86_64. `passthru.tests` and `nixosTests.openssh` pass on nixos x86_64.
