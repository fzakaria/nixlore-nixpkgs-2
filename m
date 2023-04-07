From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2:init at 1.26.3+rke2r1
Date: Fri, 07 Apr 2023 00:27:12 +0000
Message-ID: <224120.r1375705957@nixpkgs.nixlore.dev>
In-Reply-To: <224120@nixpkgs.nixlore.dev>
References: <224120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224120#pullrequestreview-1375705957
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs!

This looks just about perfect, but the addition to maintainer-list.nix should be split out into a separate commit (it's [buried in the manual](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers) but hopefully we have it up-front in CONTRIBUTING.md at some point) and the commit adding rke2 should read exactly `rke2: init at 1.26.3+rke2r1`

Thank you for your contribution!
