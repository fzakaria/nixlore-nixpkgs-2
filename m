From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gen-license: init at 0.1.2
Date: Sun, 23 Jul 2023 20:50:33 +0000
Message-ID: <244600.r1542393052@nixpkgs.nixlore.dev>
In-Reply-To: <244600@nixpkgs.nixlore.dev>
References: <244600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244600#pullrequestreview-1542393052
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to nixpkgs!

Looks good, just one thing:
Could you please split the change to `maintainer-list.nix` into its own separate commit?

Meaning two commits in total:
1. `maintainers: add ryanccn`
1. `gen-license: init at 0.1.2`

Thanks!

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers for reference :)
