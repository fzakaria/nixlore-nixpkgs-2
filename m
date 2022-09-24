From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] redis: 7.0.4 -> 7.0.5
Date: Sat, 24 Sep 2022 18:54:25 +0000
Message-ID: <192758.c1257043900@nixpkgs.nixlore.dev>
In-Reply-To: <192758@nixpkgs.nixlore.dev>
References: <192758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192758#issuecomment-1257043900
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` happy, macos 10.15 & nixos x86_64. `nixosTests.redis` passes.

Did find myself getting an unusually high number of unit test failures though, compared to the testing on unstable we did.
