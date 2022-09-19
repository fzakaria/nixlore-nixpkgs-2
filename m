From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: dont rely on NIX_BUILD_TOP in cargoSetupPostPatchHook
Date: Mon, 19 Sep 2022 17:19:01 +0000
Message-ID: <191251.r1112610467@nixpkgs.nixlore.dev>
In-Reply-To: <191251@nixpkgs.nixlore.dev>
References: <191251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191251#pullrequestreview-1112610467
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested building `spotifyd` in a nix-shell (passes now).

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
