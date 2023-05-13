From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thanos: pin to Go 1.19
Date: Sat, 13 May 2023 17:27:04 +0000
Message-ID: <231624.r1425443874@nixpkgs.nixlore.dev>
In-Reply-To: <231624@nixpkgs.nixlore.dev>
References: <231624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231624#pullrequestreview-1425443874
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy, macos 10.15 & nixos x86_64.

`nixosTests.prometheus` passes (but isn't a `passthru.tests` even though it seems to exercise thanos :shrug: )

Reviewed-by: risicle <risicle@users.noreply.github.com>
