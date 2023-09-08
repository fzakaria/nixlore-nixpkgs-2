From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bun: 0.8.1 -> 1.0.0
Date: Fri, 08 Sep 2023 14:33:11 +0000
Message-ID: <254046.r1617629146@nixpkgs.nixlore.dev>
In-Reply-To: <254046@nixpkgs.nixlore.dev>
References: <254046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254046#pullrequestreview-1617629146
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You beat me to it! Please update the changelog URL in the meta section as the latest blog post doesn't use the full semver version but rather 1.0 in the URL.

Also if you could follow the PR template and https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md guide (amend your commit message to `bun: 0.8.1 -> 1.0.0`)

Ideally you want to add yourself to the [maintainers list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) too, in a separate commit that should come first.

See my version here https://github.com/NixOS/nixpkgs/commit/093a9fdbd8a2a84134e4ef38a9e8bcd834e7ef34
