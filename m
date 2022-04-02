From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzip: 0.641 -> 0.650
Date: Sat, 02 Apr 2022 16:05:46 +0000
Message-ID: <162191.c1086669237@nixpkgs.nixlore.dev>
In-Reply-To: <162191@nixpkgs.nixlore.dev>
References: <162191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162191#issuecomment-1086669237
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` happy, macos 10.15 & nixos x86_64. Package itself builds, nixos aarch64.

`pkgsCross.aarch64-multiplatform` `pkgsMusl` variants build ok. `pkgsStatic` variant already broken.
