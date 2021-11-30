From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/PULL_REQUEST_TEMPLATE.md, CONTRIBUTING.md: 21.11 -> 22.05
Date: Tue, 30 Nov 2021 04:57:01 +0000
Message-ID: <147977.rc758931005@nixpkgs.nixlore.dev>
In-Reply-To: <147977.patch.10d9e5ccedb8@nixpkgs.nixlore.dev>
References: <147977@nixpkgs.nixlore.dev> <147977.patch.10d9e5ccedb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147977#discussion_r758931005
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -53,10 +53,10 @@ For package version upgrades and such a one-line commit message is usually suffi
>  Follow these steps to backport a change into a release branch in compliance with the [commit policy](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches).
>  
>  1. Take note of the commits in which the change was introduced into `master` branch.
> -2. Check out the target _release branch_, e.g. `release-20.09`. Do not use a _channel branch_ like `nixos-20.09` or `nixpkgs-20.09`.

Wait, do we have nixpkgs-20.09 branch or nixpkgs-21.11 branch?

Maybe I should change this to nixpkgs-21.11-darwin?
