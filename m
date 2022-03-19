From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: 7.0.2 -> 7.1.0
Date: Sat, 19 Mar 2022 23:04:55 +0000
Message-ID: <164526.r915041439@nixpkgs.nixlore.dev>
In-Reply-To: <164526@nixpkgs.nixlore.dev>
References: <164526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164526#pullrequestreview-915041439
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks sensible to me. `nixpkgs-review` happy, nixos x86_64. Already broken on darwin. `nixosTests.prometheus-exporters.varnish` happy - would be good to have a proper nixos test though.

Reviewed-by: risicle <risicle@users.noreply.github.com>
