From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: add python3Packages.wandb dependency
Date: Fri, 25 Feb 2022 06:47:03 +0000
Message-ID: <161725.c1050573467@nixpkgs.nixlore.dev>
In-Reply-To: <161725@nixpkgs.nixlore.dev>
References: <161725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161725#issuecomment-1050573467
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd think that's a sensible action, yes.

This way, this PR gets reviewed and merged faster and mass rebuilds (due to dnspython) should go to staging (and will take some time to get merged)
