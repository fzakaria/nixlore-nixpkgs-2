From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: add extraConfigBeforePlugins (backport) [23.05]
Date: Sun, 15 Oct 2023 13:30:50 +0000
Message-ID: <260858.r1678795440@nixpkgs.nixlore.dev>
In-Reply-To: <260858@nixpkgs.nixlore.dev>
References: <260858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260858#pullrequestreview-1678795440
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tmux: add extraConfigBeforePlugins
> 
> Backport of https://github.com/NixOS/nixpkgs/commit/addfb000c4f2ae2643886c7c3206b7b06fdad850

Nit: Can you do the backport with `git cherry-pick -x` as described in CONTRIBUTING.md?
