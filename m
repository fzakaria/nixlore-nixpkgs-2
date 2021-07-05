From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: test athUserRegulatoryDomain builds with default kernel
Date: Mon, 05 Jul 2021 12:46:47 +0000
Message-ID: <129321.c874085402@nixpkgs.nixlore.dev>
In-Reply-To: <129321@nixpkgs.nixlore.dev>
References: <129321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129321#issuecomment-874085402
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should make `kernel-latest-ath-user-regd` an alias of `kernel-ath-user-regd` as some are used to run this test? We should at least point them to the right one, I guess.
