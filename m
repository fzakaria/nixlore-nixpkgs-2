From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: fix diskless VMs (round 2)
Date: Thu, 25 May 2023 10:27:20 +0000
Message-ID: <233847.r1443581527@nixpkgs.nixlore.dev>
In-Reply-To: <233847@nixpkgs.nixlore.dev>
References: <233847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233847#pullrequestreview-1443581527
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, but this absolutely must be verified not to cause any test regressions on Hydra when compared to its base.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
