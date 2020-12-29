From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix nixUnstable cross compilation
Date: Tue, 29 Dec 2020 23:28:30 +0000
Message-ID: <107909.c752274963@nixpkgs.nixlore.dev>
In-Reply-To: <107909@nixpkgs.nixlore.dev>
References: <107909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107909#issuecomment-752274963
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks x86_64-darwin issue looks like https://github.com/NixOS/nix/issues/3605. I don't think it's gotten worse with this update.

Hydra will need https://github.com/NixOS/hydra/pull/843 and https://github.com/NixOS/hydra/pull/840 to be merged.
