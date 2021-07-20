From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Backport Mesa 21.1.x to 21.05
Date: Tue, 20 Jul 2021 14:37:15 +0000
Message-ID: <130786.r710661165@nixpkgs.nixlore.dev>
In-Reply-To: <130786@nixpkgs.nixlore.dev>
References: <130786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130786#pullrequestreview-710661165
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds OK, at least in principle.  We were even tentatively planning to get mesa 21.1.

This 21.1.4 [has been](https://hydra.nixos.org/job/nixpkgs/trunk/mesa.x86_64-linux) on master for over two weeks.  I hope we haven't missed some significant breakage (e.g. hidden by another master fix).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
