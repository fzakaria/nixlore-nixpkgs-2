From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: only disable assembly on riscv-cross builds
Date: Fri, 16 Dec 2022 10:23:32 +0000
Message-ID: <206230.c1354516610@nixpkgs.nixlore.dev>
In-Reply-To: <206230@nixpkgs.nixlore.dev>
References: <206230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206230#issuecomment-1354516610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so a workaround for the current `staging-next` (mainly to avoid rebuilds on x86_64-darwin) and this PR as proper solution since the next iteration.
