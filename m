From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing/adding python27 derivations
Date: Wed, 12 Aug 2020 18:10:07 +0000
Message-ID: <93978.c673029735@nixpkgs.nixlore.dev>
In-Reply-To: <93978@nixpkgs.nixlore.dev>
References: <93978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93978#issuecomment-673029735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backports are applied to master branch, then the release branch (you are going directly to release branch)

for backport PRs, you want to target `release-YY-MM`, not `nixos-YY-MM`
