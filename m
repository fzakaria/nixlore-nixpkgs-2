From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.4 -> 7.0.5
Date: Thu, 22 Sep 2022 22:12:36 +0000
Message-ID: <192460.c1255608881@nixpkgs.nixlore.dev>
In-Reply-To: <192460@nixpkgs.nixlore.dev>
References: <192460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192460#issuecomment-1255608881
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't appear to be new but looks like the tests fail for `pkgsStatic.redis`. Should look at that sometime.

`nixpkgs-review` happy, macos 10.15 & nixos x86_64. `nixosTests.redis` & `nixosTests.prometheus-exporters.redis` pass.
