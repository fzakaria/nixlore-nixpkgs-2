From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Tue, 23 May 2023 13:06:02 +0000
Message-ID: <233439.c1559297019@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1559297019
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all the (blocking) issues with https://github.com/NixOS/nix/pull/5588 have been resolved with https://github.com/NixOS/nix/pull/7925 . There's still https://github.com/NixOS/nix/pull/7929 which is a less hacky fix, but it's not required.
