From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 1.1.1k -> 1.1.1l
Date: Sat, 28 Aug 2021 15:05:13 +0000
Message-ID: <135611.c907639054@nixpkgs.nixlore.dev>
In-Reply-To: <135611@nixpkgs.nixlore.dev>
References: <135611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135611#issuecomment-907639054
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the revert of the revert was pushed to staging-next, but all staging builds had been canceled. We should probably get this back on track on master. Does it make sense to wait for last nights eval to finish building though?

You mean https://hydra.nixos.org/eval/1700096#tabs-unfinished? because that looks canceled.

Warning: I'm really a starter around Hydra stuff. Also couldn't find another eval that contains this. So I personally would say merge into master to kick off a new eval.
