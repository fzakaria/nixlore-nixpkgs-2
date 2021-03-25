From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra.nixos.org nixpkgs/nixos jobs coordination
Date: Thu, 25 Mar 2021 16:01:11 +0000
Message-ID: <117495.c807003014@nixpkgs.nixlore.dev>
In-Reply-To: <117495@nixpkgs.nixlore.dev>
References: <117495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117495#issuecomment-807003014
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openssl updates are in `master` and `release-20.09`. Evaluations have been triggered and now we're waiting for the update to reach the channels, before other jobs will be restarted again.

https://github.com/NixOS/nixpkgs/pull/117588
https://github.com/NixOS/nixpkgs/pull/117589
