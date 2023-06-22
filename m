From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flaca: init at 2.2.1
Date: Thu, 22 Jun 2023 15:29:41 +0000
Message-ID: <239210.rc1238701078@nixpkgs.nixlore.dev>
In-Reply-To: <239210.patch.0359cd490ef3@nixpkgs.nixlore.dev>
References: <239210@nixpkgs.nixlore.dev> <239210.patch.0359cd490ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239210#discussion_r1238701078
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Please split this change to `maintainers/maintainer-list.nix` into to a separate commit called
`maintainers: add zzzsy`

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers

So two commits in total:
1. `maintainers: add zzzsy`
1. `flaca: init at 2.2.1`

Thank you!
