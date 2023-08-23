From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: set the meta.mainProgram
Date: Wed, 23 Aug 2023 09:18:35 +0000
Message-ID: <250748.c1689594950@nixpkgs.nixlore.dev>
In-Reply-To: <250748@nixpkgs.nixlore.dev>
References: <250748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250748#issuecomment-1689594950
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's needed so I can call lib.getExe on it without the warning. I'm implementing a NixOS module for it.
