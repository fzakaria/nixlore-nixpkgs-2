From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update poetry2nix and nixops_unstable
Date: Tue, 04 Oct 2022 13:50:19 +0000
Message-ID: <193552.c1267033224@nixpkgs.nixlore.dev>
In-Reply-To: <193552@nixpkgs.nixlore.dev>
References: <193552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193552#issuecomment-1267033224
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did get a successful build out of this, but it seems that master has regressed since the fork point of this PR.
Releasing poetry2nix before mentioned fixes get in would be inappropriate, so this PR should wait for a compatible poetry2nix release, at which point its commits seem rather useless.
