From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] libsndfile: 1.0.30 -> 1.0.31
Date: Sat, 14 Aug 2021 14:47:08 +0000
Message-ID: <134004.c898903440@nixpkgs.nixlore.dev>
In-Reply-To: <134004@nixpkgs.nixlore.dev>
References: <134004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134004#issuecomment-898903440
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sneaky cherry-pick across to `release-21.05` successfully builds `python39Packages.soundfile` `twolame` `portaudio` & `sox` on macos 10.15 & nixos x86_64 (and nixos-only `soundtracker` `xine-lib` & `ardour`).
