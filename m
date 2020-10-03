From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.poetry: 1.0.10 -> 1.1.0
Date: Sat, 03 Oct 2020 21:01:48 +0000
Message-ID: <99507.c703164281@nixpkgs.nixlore.dev>
In-Reply-To: <99507@nixpkgs.nixlore.dev>
References: <99507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99507#issuecomment-703164281
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` shows three build failures (`ape lexicon python37Packages.toggl-cli`), and I think they are all dependent on two existing PRs:
1. https://github.com/NixOS/nixpkgs/pull/99496 for ape and lexicon
2. https://github.com/NixOS/nixpkgs/pull/98886 for toggl
