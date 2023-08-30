From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix tpm_crb failed
Date: Wed, 30 Aug 2023 01:31:04 +0000
Message-ID: <250405.c1698359086@nixpkgs.nixlore.dev>
In-Reply-To: <250405@nixpkgs.nixlore.dev>
References: <250405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250405#issuecomment-1698359086
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TPM also fails on Linux 6.5.0

Update patch to [v3](https://lore.kernel.org/lkml/20230822231510.2263255-1-jarkko@kernel.org/), and it works for me on 6.5.0.
