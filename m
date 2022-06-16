From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added adw-gtk3 gtk theme
Date: Thu, 16 Jun 2022 01:31:03 +0000
Message-ID: <177821.r1008385414@nixpkgs.nixlore.dev>
In-Reply-To: <177821@nixpkgs.nixlore.dev>
References: <177821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177821#pullrequestreview-1008385414
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome and thanks for this! I want this package a while ago, but have no time to maintain this package, I actually packaged 1.3 in https://github.com/NixOS/nixpkgs/issues/162432#issuecomment-1056928781, maybe you will wish to take a look at it and try if it also works for 2.0

 Can you also please:
- [ ] Target `master` branch. To avoid pinging CODEOWNERS you can follow the instructions [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) to change the target branch.
- [ ] Add the package to `pkgs/top-level/all-packages.nix`.
- [ ] Add yourself to `maintainers/maintainer-list.nix` with a separate commit.
- [ ] Add yourself as a maintainer of this package.
- [ ] Follow CONTRIBUTING.md when writing commit message.
