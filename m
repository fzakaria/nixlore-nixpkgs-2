From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: test athUserRegulatoryDomain builds with default kernel
Date: Mon, 05 Jul 2021 12:43:08 +0000
Message-ID: <129321.c874083252@nixpkgs.nixlore.dev>
In-Reply-To: <129321@nixpkgs.nixlore.dev>
References: <129321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129321#issuecomment-874083252
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You missed the `name` attribute :)

https://github.com/NixOS/nixpkgs/blob/b86dba54a318e910b84fb0ddbc074219c20774d1/nixos/tests/kernel-latest-ath-user-regd.nix#L2
