From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Wed, 09 Nov 2022 00:12:58 +0000
Message-ID: <197478.c1308010416@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1308010416
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like someone else beat us to it: https://github.com/NixOS/nixpkgs/pull/192813

Do we want to close this, or should I rebase on top of their changes so we can have working tests and a proper `meta.broken`?
