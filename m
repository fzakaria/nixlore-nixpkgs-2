From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/adapters.nix: Fix for overlay style arguments
Date: Tue, 14 Jun 2022 00:02:02 +0000
Message-ID: <176385.c1154564019@nixpkgs.nixlore.dev>
In-Reply-To: <176385@nixpkgs.nixlore.dev>
References: <176385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176385#issuecomment-1154564019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fix, it facilitates backports that depend on it and we haven't seen any issues with the fix after a week (probably) of it being in the channel, so +1 for backport.
