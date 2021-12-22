From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] vala-lint: fix build on vala-0.54
Date: Wed, 22 Dec 2021 02:30:28 +0000
Message-ID: <151656.r838019394@nixpkgs.nixlore.dev>
In-Reply-To: <151656@nixpkgs.nixlore.dev>
References: <151656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151656#pullrequestreview-838019394
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://hydra.nixos.org/job/nixpkgs/staging-next/vala-lint.x86_64-linux

I cherry-picked the vala 0.54.2 -> 0.54.3 update https://github.com/NixOS/nixpkgs/commit/f7a01054e93a0dcadc0c4495c700f3487161ff4e to master and was able to reproduce this and I believe the update broke this, this looks good to me, thanks!

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
