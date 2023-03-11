From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bats: 1.8.2 -> 1.9.0
Date: Sat, 11 Mar 2023 18:28:18 +0000
Message-ID: <220630.r1335919922@nixpkgs.nixlore.dev>
In-Reply-To: <220630@nixpkgs.nixlore.dev>
References: <220630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220630#pullrequestreview-1335919922
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Tested locally with `nix-build -A bats.tests` and `nix-build -A resholve.tests`.

Thanks for picking this up. I noticed the release, but decided to wait for r-ryantm to open an update and then forgot to go check on why it hadn't come through.

For posterity, change notes: https://github.com/bats-core/bats-core/releases/tag/v1.9.0

Reviewed-by: abathur <abathur@users.noreply.github.com>
