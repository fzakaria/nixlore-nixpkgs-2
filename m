From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Mon, 12 Sep 2022 23:32:44 +0000
Message-ID: <190373.r1104945968@nixpkgs.nixlore.dev>
In-Reply-To: <190373@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#pullrequestreview-1104945968
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 190373` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dolphin-emu-beta

---

`dolphin-emu-nogui --version` works and says `Dolphin 5.0-16793`, but I don't have any backups of my games on this machine to test and `Dolphin` complains about wanting at least macOS 10.14.0 (I'm on 10.13.6).
