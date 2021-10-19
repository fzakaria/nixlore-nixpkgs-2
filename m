From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calligra office build fails on unstable branch
Date: Tue, 19 Oct 2021 17:01:34 +0000
Message-ID: <137794.c946921703@nixpkgs.nixlore.dev>
In-Reply-To: <137794@nixpkgs.nixlore.dev>
References: <137794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137794#issuecomment-946921703
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with flakes. If it's `nixpkgs-unstable` then it would make sense as change did not reach there yet. If you can find commit version it bases on (maybe via `$nix flake metadata`) we can match it's state.
