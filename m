From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 3.0.0 -> 5.0.0
Date: Thu, 14 Jul 2022 19:25:09 +0000
Message-ID: <181405.r1039373567@nixpkgs.nixlore.dev>
In-Reply-To: <181405@nixpkgs.nixlore.dev>
References: <181405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181405#pullrequestreview-1039373567
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`passthru.tests` build happily for me, macos 10.15 & nixos x86_64. Package builds, nixos aarch64 & `pkgsCross.aarch64-multiplatform` variant.

Think this is the most we sensibly test before it goes into staging.

Reviewed-by: risicle <risicle@users.noreply.github.com>
